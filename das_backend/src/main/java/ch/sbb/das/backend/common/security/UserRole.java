package ch.sbb.das.backend.common.security;

import lombok.experimental.UtilityClass;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;

import java.util.Arrays;
import java.util.Objects;

@UtilityClass
public final class UserRole {
    private static final String ROLE_PREFIX = "ROLE_";

    public static final String OBSERVER = "observer";
    public static final String DRIVER = "driver";
    /**
     * Grants read and write access to all RU areas. Kept for backward compatibility until all organisations assign {@link #RU_READER} and the writer roles.
     */
    public static final String RU_ADMIN = "ru_admin";
    /**
     * Grants read access to all RU areas. Required in addition to every RU writer role.
     */
    public static final String RU_READER = "ru_reader";
    public static final String RU_INDICATION_WRITER = "ru_indication_writer";
    public static final String RU_BANK_HOLIDAY_WRITER = "ru_bank_holiday_writer";
    public static final String RU_EXTERNAL_LINK_WRITER = "ru_external_link_writer";
    public static final String RU_FEATURE_TOGGLE_WRITER = "ru_feature_toggle_writer";
    public static final String ADMIN = "admin";
    public static final String SBB_CARGO = "sbb_cargo";

    public static boolean hasRole(String... roles) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        if (authentication == null || !authentication.isAuthenticated()) {
            return false;
        }

        return Arrays.stream(roles)
                .map(role -> ROLE_PREFIX + role)
                .anyMatch(roleString -> authentication.getAuthorities().stream()
                        .anyMatch(authority -> Objects.equals(authority.getAuthority(), roleString)));
    }
}
