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
import java.util.function.Supplier;
import java.util.stream.Stream;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.test.context.jdbc.Sql;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;

@IntegrationTest
@Sql("classpath:createCompaniesAndTenants.sql")
class RuRoleAuthorizationIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    private record Area(String path, String writerRole) {

    }

    private static Stream<Area> areas() {
        return Stream.of(
            new Area(API_RU_INDICATIONS, UserRole.RU_INDICATION_WRITER),
            new Area(API_RU_INDICATION_TEMPLATES, UserRole.RU_INDICATION_WRITER),
            new Area(API_SPECIAL_HOLIDAYS, UserRole.RU_SPECIAL_HOLIDAY_WRITER),
            new Area(API_ADMIN_EXTERNAL_LINKS, UserRole.RU_EXTERNAL_LINK_WRITER),
            new Area(API_RU_FEATURES, UserRole.RU_FEATURE_TOGGLE_WRITER));
    }

    private static String[] writerRoles() {
        return areas().map(Area::writerRole).distinct().toArray(String[]::new);
    }

    static Stream<String> readPaths() {
        return Stream.concat(areas().map(Area::path), Stream.of(API_LOCATIONS, API_COMPANIES + "/authorized"));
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

    static Stream<WriteRequest> writeRequests() {
        return areas().flatMap(area -> Stream.of(
            new WriteRequest("POST " + area.path(), () -> post(area.path()).contentType(MediaType.APPLICATION_JSON).content("{}"), area.writerRole()),
            new WriteRequest("PUT " + area.path(), () -> put(area.path() + "/1").contentType(MediaType.APPLICATION_JSON).content("{}"), area.writerRole()),
            new WriteRequest("DELETE " + area.path(), () -> delete(area.path()).contentType(MediaType.APPLICATION_JSON).content("{\"ids\":[]}"),
                area.writerRole())));
    }

    private ResultActions perform(MockHttpServletRequestBuilder request, boolean adminTenant, String... roles) throws Exception {
        return mockMvc.perform(request.with(authentication(WithMockRoleSecurityContextFactory.authentication(adminTenant, roles))));
    }

    @DisplayName("read_ruReader_ok|E8xZZxYjTCMse7rmN0NV|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("readPaths")
    void read_ruReader_ok(String path) throws Exception {
        perform(get(path), false, UserRole.RU_READER)
            .andExpect(status().isOk());
    }

    @DisplayName("read_writerWithoutReader_forbidden|WpibMtKvxWUoPGy5NGNA|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("readPaths")
    void read_writerWithoutReader_forbidden(String path) throws Exception {
        perform(get(path), false, writerRoles())
            .andExpect(status().isForbidden());
    }

    @DisplayName("write_readerWithAreaWriter_badRequest|PhVwul8Lywg6rTyLM3j2|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_readerWithAreaWriter_badRequest(WriteRequest request) throws Exception {
        perform(request.builder().get(), false, UserRole.RU_READER, request.writerRole())
            .andExpect(status().isBadRequest());
    }

    @DisplayName("write_readerWithOtherWriters_forbidden|jJleLgYyxgiF5m2cwaJZ|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_readerWithOtherWriters_forbidden(WriteRequest request) throws Exception {
        String[] roles = Stream.concat(Stream.of(UserRole.RU_READER), Stream.of(writerRoles()).filter(role -> !role.equals(request.writerRole())))
            .toArray(String[]::new);
        perform(request.builder().get(), false, roles)
            .andExpect(status().isForbidden());
    }

    @DisplayName("write_writerWithoutReader_forbidden|HxG9nVQNAqHALaz7RxpB|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_writerWithoutReader_forbidden(WriteRequest request) throws Exception {
        perform(request.builder().get(), false, request.writerRole())
            .andExpect(status().isForbidden());
    }

    @DisplayName("write_ruReader_forbidden|2qrIeOIhLB10ZH7QjZcm|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_ruReader_forbidden(WriteRequest request) throws Exception {
        perform(request.builder().get(), false, UserRole.RU_READER)
            .andExpect(status().isForbidden());
    }

    @DisplayName("write_ruAdmin_badRequest|qzzF7zbf0xgLSC3R60SJ|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_ruAdmin_badRequest(WriteRequest request) throws Exception {
        perform(request.builder().get(), false, UserRole.RU_ADMIN)
            .andExpect(status().isBadRequest());
    }

    @DisplayName("write_admin_badRequest|R2yhuOlyfZQUFDiKCcvk|tests:2314")
    @ParameterizedTest(name = "{0}")
    @MethodSource("writeRequests")
    void write_admin_badRequest(WriteRequest request) throws Exception {
        perform(request.builder().get(), true, UserRole.ADMIN)
            .andExpect(status().isBadRequest());
    }
}
