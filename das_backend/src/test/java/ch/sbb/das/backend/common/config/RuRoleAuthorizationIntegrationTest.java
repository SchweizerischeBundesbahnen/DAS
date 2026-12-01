package ch.sbb.das.backend.common.config;

import static ch.sbb.das.backend.companies.internal.CompanyController.API_COMPANIES;
import static ch.sbb.das.backend.externallinks.internal.ExternalLinkController.API_ADMIN_EXTERNAL_LINKS;
import static ch.sbb.das.backend.features.internal.RuFeatureController.API_RU_FEATURES;
import static ch.sbb.das.backend.indications.internal.RuIndicationController.API_RU_INDICATIONS;
import static ch.sbb.das.backend.indications.internal.RuIndicationTemplateController.API_RU_INDICATION_TEMPLATES;
import static ch.sbb.das.backend.indications.internal.SpecialHolidayController.API_SPECIAL_HOLIDAYS;
import static ch.sbb.das.backend.locations.internal.TafTapLocationController.API_LOCATIONS;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.authentication;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import ch.sbb.das.backend.IntegrationTest;
import ch.sbb.das.backend.WithMockRoleSecurityContextFactory;
import ch.sbb.das.backend.common.security.UserRole;
import java.util.List;
import java.util.function.Supplier;
import java.util.stream.Stream;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.test.context.jdbc.Sql;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;

/**
 * Role matrix for the RU areas of the admin tool: {@link UserRole#RU_READER} reads every area, each writer role adds write access to its own area.
 */
@IntegrationTest
@Sql("classpath:createCompaniesAndTenants.sql")
class RuRoleAuthorizationIntegrationTest {

    private static final List<String> WRITER_ROLES = List.of(UserRole.RU_INDICATION_WRITER, UserRole.RU_BANK_HOLIDAY_WRITER, UserRole.RU_EXTERNAL_LINK_WRITER,
        UserRole.RU_FEATURE_TOGGLE_WRITER);

    @Autowired
    private MockMvc mockMvc;

    static Stream<String> readPaths() {
        return Stream.of(API_RU_INDICATIONS, API_RU_INDICATION_TEMPLATES, API_SPECIAL_HOLIDAYS, API_ADMIN_EXTERNAL_LINKS, API_RU_FEATURES, API_LOCATIONS,
            API_COMPANIES + "/authorized");
    }

    /**
     * A write request with an invalid body: it fails validation with 400 once it passes the security filter, before any company check.
     */
    record WriteRequest(String name, Supplier<MockHttpServletRequestBuilder> builder, String writerRole) {

        @Override
        public String toString() {
            return name;
        }
    }

    private record Area(String path, String writerRole) {

    }

    static Stream<WriteRequest> writeRequests() {
        return Stream.of(
                new Area(API_RU_INDICATIONS, UserRole.RU_INDICATION_WRITER),
                new Area(API_RU_INDICATION_TEMPLATES, UserRole.RU_INDICATION_WRITER),
                new Area(API_SPECIAL_HOLIDAYS, UserRole.RU_BANK_HOLIDAY_WRITER),
                new Area(API_ADMIN_EXTERNAL_LINKS, UserRole.RU_EXTERNAL_LINK_WRITER),
                new Area(API_RU_FEATURES, UserRole.RU_FEATURE_TOGGLE_WRITER))
            .flatMap(area -> Stream.of(
                new WriteRequest("POST " + area.path(), () -> post(area.path()).contentType(MediaType.APPLICATION_JSON).content("{}"), area.writerRole()),
                new WriteRequest("PUT " + area.path(), () -> put(area.path() + "/1").contentType(MediaType.APPLICATION_JSON).content("{}"), area.writerRole()),
                new WriteRequest("DELETE " + area.path(), () -> delete(area.path()).contentType(MediaType.APPLICATION_JSON).content("{\"ids\":[]}"),
                    area.writerRole())));
    }

    @DisplayName("read_ok_ruReader|E8xZZxYjTCMse7rmN0NV|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("readPaths")
    void read_ok_ruReader(String path) throws Exception {
        mockMvc.perform(get(path).with(authentication(WithMockRoleSecurityContextFactory.authentication(false, UserRole.RU_READER))))
            .andExpect(status().isOk());
    }

    @DisplayName("read_forbidden_writerWithoutReader|WpibMtKvxWUoPGy5NGNA|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("readPaths")
    void read_forbidden_writerWithoutReader(String path) throws Exception {
        mockMvc.perform(get(path).with(authentication(WithMockRoleSecurityContextFactory.authentication(false, WRITER_ROLES.toArray(String[]::new)))))
            .andExpect(status().isForbidden());
    }

    @DisplayName("write_badRequest_readerWithAreaWriter|PhVwul8Lywg6rTyLM3j2|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_badRequest_readerWithAreaWriter(WriteRequest request) throws Exception {
        mockMvc.perform(request.builder().get().with(authentication(WithMockRoleSecurityContextFactory.authentication(false, UserRole.RU_READER, request.writerRole()))))
            .andExpect(status().isBadRequest());
    }

    @DisplayName("write_forbidden_readerWithOtherWriters|jJleLgYyxgiF5m2cwaJZ|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_forbidden_readerWithOtherWriters(WriteRequest request) throws Exception {
        String[] roles = Stream.concat(Stream.of(UserRole.RU_READER), WRITER_ROLES.stream().filter(role -> !role.equals(request.writerRole())))
            .toArray(String[]::new);
        mockMvc.perform(request.builder().get().with(authentication(WithMockRoleSecurityContextFactory.authentication(false, roles))))
            .andExpect(status().isForbidden());
    }

    @DisplayName("write_forbidden_writerWithoutReader|HxG9nVQNAqHALaz7RxpB|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_forbidden_writerWithoutReader(WriteRequest request) throws Exception {
        mockMvc.perform(request.builder().get().with(authentication(WithMockRoleSecurityContextFactory.authentication(false, request.writerRole()))))
            .andExpect(status().isForbidden());
    }

    @DisplayName("write_forbidden_ruReader|2qrIeOIhLB10ZH7QjZcm|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_forbidden_ruReader(WriteRequest request) throws Exception {
        mockMvc.perform(request.builder().get().with(authentication(WithMockRoleSecurityContextFactory.authentication(false, UserRole.RU_READER))))
            .andExpect(status().isForbidden());
    }

    @DisplayName("write_badRequest_ruAdmin|qzzF7zbf0xgLSC3R60SJ|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_badRequest_ruAdmin(WriteRequest request) throws Exception {
        mockMvc.perform(request.builder().get().with(authentication(WithMockRoleSecurityContextFactory.authentication(false, UserRole.RU_ADMIN))))
            .andExpect(status().isBadRequest());
    }

    @DisplayName("write_badRequest_admin|R2yhuOlyfZQUFDiKCcvk|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_badRequest_admin(WriteRequest request) throws Exception {
        mockMvc.perform(request.builder().get().with(authentication(WithMockRoleSecurityContextFactory.authentication(true, UserRole.ADMIN))))
            .andExpect(status().isBadRequest());
    }
}
