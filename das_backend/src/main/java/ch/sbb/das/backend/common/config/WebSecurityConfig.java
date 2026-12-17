package ch.sbb.das.backend.common.config;

import static ch.sbb.das.backend.appversions.internal.AppVersionController.API_APP_VERSIONS;
import static ch.sbb.das.backend.cargo.api.v1.FormationController.API_FORMATIONS;
import static ch.sbb.das.backend.cargo.api.v1.TransportPaperController.API_TRANSPORT_PAPERS;
import static ch.sbb.das.backend.companies.internal.CompanyController.API_COMPANIES;
import static ch.sbb.das.backend.companies.internal.CompanyController.API_TENANTS;
import static ch.sbb.das.backend.departures.internal.DepartureController.API_DEPARTURES;
import static ch.sbb.das.backend.driversettings.internal.SettingsController.API_SETTINGS;
import static ch.sbb.das.backend.externallinks.internal.ExternalLinkController.API_ADMIN_EXTERNAL_LINKS;
import static ch.sbb.das.backend.externallinks.internal.ExternalLinkController.API_DRIVER_EXTERNAL_LINKS;
import static ch.sbb.das.backend.features.internal.RuFeatureController.API_RU_FEATURES;
import static ch.sbb.das.backend.indications.internal.RuIndicationController.API_DRIVER_RU_INDICATION_MATCHES;
import static ch.sbb.das.backend.indications.internal.RuIndicationController.API_RU_INDICATIONS;
import static ch.sbb.das.backend.indications.internal.RuIndicationTemplateController.API_RU_INDICATION_TEMPLATES;
import static ch.sbb.das.backend.indications.internal.SpecialHolidayController.API_SPECIAL_HOLIDAYS;
import static ch.sbb.das.backend.locations.internal.TafTapLocationController.API_LOCATIONS;
import static ch.sbb.das.backend.personalnotes.internal.PersonalNoteController.API_PERSONAL_NOTES;
import static ch.sbb.das.backend.trainjourneyplan.infrastructure.TrainIdentificationController.API_DRIVER_TRAIN_IDENTIFICATION_COMPANIES;
import static ch.sbb.das.backend.userproperties.internal.UserPropertyController.API_USER_PROPERTIES;
import static org.springframework.security.config.Customizer.withDefaults;

import ch.sbb.das.backend.common.error.ProblemAccessDeniedHandler;
import ch.sbb.das.backend.common.error.ProblemAuthenticationEntryPoint;
import ch.sbb.das.backend.common.security.UserRole;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;
import org.springframework.http.HttpMethod;
import org.springframework.security.authorization.AuthorityAuthorizationManager;
import org.springframework.security.authorization.AuthorizationManager;
import org.springframework.security.authorization.AuthorizationManagers;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationConverter;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.access.intercept.RequestAuthorizationContext;

/**
 * Production security.
 * <p>
 * Rejections are answered with a {@link ch.sbb.das.backend.common.Problem} body and the RFC 6750 {@code WWW-Authenticate} header.
 *
 * @see JWTConfig
 */
@Configuration
@Profile("!local-no-docker")
@EnableWebSecurity
@EnableMethodSecurity
public class WebSecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http, JwtAuthenticationConverter jwtAuthenticationConverter, ProblemAuthenticationEntryPoint authenticationEntryPoint,
        ProblemAccessDeniedHandler accessDeniedHandler) {
        http.authorizeHttpRequests(authorize -> authorize
                .requestMatchers("/swagger-ui/**", "/v3/api-docs/**").permitAll()
                .requestMatchers("/actuator/health/**").permitAll()
                .requestMatchers(API_SETTINGS, API_FORMATIONS, API_DEPARTURES + "/**", API_DRIVER_RU_INDICATION_MATCHES, API_DRIVER_EXTERNAL_LINKS, API_DRIVER_TRAIN_IDENTIFICATION_COMPANIES,
                    API_USER_PROPERTIES + "/**", API_PERSONAL_NOTES + "/**")
                .hasAnyRole(UserRole.OBSERVER, UserRole.DRIVER)
                .requestMatchers(API_TRANSPORT_PAPERS + "/**")
                .hasRole(UserRole.SBB_CARGO)
                .requestMatchers(HttpMethod.GET, API_RU_INDICATION_TEMPLATES + "/**", API_SPECIAL_HOLIDAYS + "/**", API_RU_INDICATIONS + "/**", API_ADMIN_EXTERNAL_LINKS + "/**",
                    API_COMPANIES + "/authorized", API_RU_FEATURES + "/**", API_LOCATIONS)
                .hasAnyRole(UserRole.ADMIN, UserRole.RU_ADMIN, UserRole.RU_READER)
                .requestMatchers(API_RU_INDICATION_TEMPLATES + "/**", API_RU_INDICATIONS + "/**")
                .access(ruWriter(UserRole.RU_INDICATION_WRITER))
                .requestMatchers(API_SPECIAL_HOLIDAYS + "/**")
                .access(ruWriter(UserRole.RU_SPECIAL_HOLIDAY_WRITER))
                .requestMatchers(API_ADMIN_EXTERNAL_LINKS + "/**")
                .access(ruWriter(UserRole.RU_EXTERNAL_LINK_WRITER))
                .requestMatchers(API_RU_FEATURES + "/**")
                .access(ruWriter(UserRole.RU_FEATURE_TOGGLE_WRITER))
                .requestMatchers(API_APP_VERSIONS + "/**", API_TENANTS, API_COMPANIES + "/**")
                .hasRole(UserRole.ADMIN)
                .anyRequest().authenticated()
            )
            .csrf(AbstractHttpConfigurer::disable)
            .cors(withDefaults())
            .exceptionHandling(exceptions -> exceptions
                .authenticationEntryPoint(authenticationEntryPoint)
                .accessDeniedHandler(accessDeniedHandler)
            )
            .oauth2ResourceServer(oauth2 -> oauth2
                .jwt(jwt -> jwt.jwtAuthenticationConverter(jwtAuthenticationConverter))
                .authenticationEntryPoint(authenticationEntryPoint)
                .accessDeniedHandler(accessDeniedHandler)
            );
        return http.build();
    }

    /**
     * Write access to one RU area: the area's writer role on top of {@link UserRole#RU_READER}, or one of the roles with full access.
     */
    private static AuthorizationManager<RequestAuthorizationContext> ruWriter(String writerRole) {
        return AuthorizationManagers.anyOf(
            AuthorityAuthorizationManager.hasAnyRole(UserRole.ADMIN, UserRole.RU_ADMIN),
            AuthorizationManagers.allOf(AuthorityAuthorizationManager.hasRole(UserRole.RU_READER), AuthorityAuthorizationManager.hasRole(writerRole)));
    }
}
