import { computed, inject, Service } from '@angular/core';
import { Router } from '@angular/router';
import { OidcSecurityService } from 'angular-auth-oidc-client';
import { environment } from '~src/environments/environment';

export enum UserRole {
  ADMIN = 'admin',
  /**
   * Grants read and write access to all RU areas.
   *
   * @deprecated Kept for backward compatibility until all organisations assign RU_READER and the writer roles.
   */
  RU_ADMIN = 'ru_admin',
  RU_READER = 'ru_reader',
  RU_INDICATION_WRITER = 'ru_indication_writer',
  RU_SPECIAL_HOLIDAY_WRITER = 'ru_special_holiday_writer',
  RU_EXTERNAL_LINK_WRITER = 'ru_external_link_writer',
  RU_FEATURE_TOGGLE_WRITER = 'ru_feature_toggle_writer',
}

interface UserData {
  tid: string;
  name: string;
  preferred_username: string;
  oid: string;
  roles: string[];
}

@Service()
export class AuthService {
  private readonly oidcSecurityService = inject(OidcSecurityService);
  private readonly router = inject(Router);

  public readonly isAuthenticated = computed(
    () => this.oidcSecurityService.authenticated().isAuthenticated,
  );
  private readonly userData = computed(
    () => this.oidcSecurityService.userData().userData as UserData,
  );
  public readonly name = computed(() => this.userData().name);
  public readonly email = computed(() => this.userData().preferred_username);
  public readonly oid = computed(() => this.userData().oid);
  public readonly isAllowedTenant = computed(() => {
    const tid = this.userData().tid;
    return !!tid && environment.allowedTenantIds.includes(tid);
  });
  public readonly isAdmin = computed(
    () =>
      this.isAllowedTenant()
      && this.hasAnyRole(UserRole.ADMIN)
      && this.userData().tid === environment.adminTenantId,
  );
  /**
   * Admins and holders of the deprecated {@link UserRole.RU_ADMIN} role. Goes away with that role.
   */
  private readonly hasFullRuAccess = computed(
    () =>
      this.isAllowedTenant()
      // eslint-disable-next-line sonarjs/deprecation -- ru_admin stays supported until all organisations assign the new roles
      && (this.isAdmin() || this.hasAnyRole(UserRole.RU_ADMIN)),
  );
  public readonly canReadRu = computed(
    () => this.hasFullRuAccess() || (this.isAllowedTenant() && this.hasAnyRole(UserRole.RU_READER)),
  );
  public readonly canWriteRuIndications = this.canWriteRu(UserRole.RU_INDICATION_WRITER);
  public readonly canWriteSpecialHolidays = this.canWriteRu(UserRole.RU_SPECIAL_HOLIDAY_WRITER);
  public readonly canWriteExternalLinks = this.canWriteRu(UserRole.RU_EXTERNAL_LINK_WRITER);
  public readonly canWriteRuFeatures = this.canWriteRu(UserRole.RU_FEATURE_TOGGLE_WRITER);
  private readonly roles = computed(() =>
    (this.userData().roles ?? []).filter((role: string): role is UserRole =>
      Object.values(UserRole).includes(role as UserRole),
    ),
  );

  public login() {
    this.oidcSecurityService.authorize();
  }

  public async logout() {
    this.oidcSecurityService.logoffLocalMultiple();
    return this.navigateToUnauthorized();
  }

  public switchLogin() {
    this.oidcSecurityService.authorize(undefined, { customParams: { prompt: 'select_account' } });
  }

  public navigateToUnauthorized() {
    return this.router.navigate(['/unauthorized']);
  }

  /**
  A writer role only adds write access on top of {@link UserRole.RU_READER}.
  */
  private canWriteRu(writerRole: UserRole) {
    return computed(
      () => this.hasFullRuAccess() || (this.canReadRu() && this.hasAnyRole(writerRole)),
    );
  }

  private hasAnyRole(...roles: UserRole[]) {
    const userRoles = this.roles();
    return roles.some((role) => userRoles.includes(role));
  }
}
