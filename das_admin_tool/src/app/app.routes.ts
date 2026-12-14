import { inject } from '@angular/core';
import { Routes } from '@angular/router';
import { autoLoginPartialRoutesGuard } from 'angular-auth-oidc-client';
import { AuthService } from '~shared/services/auth.service';

const isTenantAllowed = () => {
  const authService = inject(AuthService);
  if (!authService.isAuthenticated()) return true;
  return authService.isAllowedTenant() || authService.navigateToUnauthorized();
};

const isAdmin = () => {
  const authService = inject(AuthService);
  if (!authService.isAuthenticated()) return true;
  return authService.isAdmin() || authService.navigateToUnauthorized();
};

const canReadRu = () => {
  const authService = inject(AuthService);
  if (!authService.isAuthenticated()) return true;
  return authService.canReadRu() || authService.navigateToUnauthorized();
};

export const routes: Routes = [
  {
    path: '',
    canActivateChild: [autoLoginPartialRoutesGuard, isTenantAllowed, canReadRu],
    children: [
      {
        path: '',
        redirectTo: 'ru-admin',
        pathMatch: 'full',
      },
      {
        path: 'das-admin',
        canActivate: [isAdmin],
        loadChildren: () => import('./das-admin/das-admin.routes').then((m) => m.routes),
      },
      {
        path: 'ru-admin',
        canActivate: [canReadRu],
        loadChildren: () => import('./ru-admin/ru-admin.routes').then((m) => m.routes),
      },
    ],
  },
  {
    path: 'unauthorized',
    loadComponent: () => import('./unauthorized/unauthorized').then((m) => m.Unauthorized),
  },
];
