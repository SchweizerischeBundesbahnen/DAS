import { Provider, signal } from '@angular/core';
import { ReadonlyFieldState } from '@angular/forms/signals';
import { AuthService } from '~shared/services/auth.service';

/**
Replaces AuthService with a user that has write access to all RU areas.
*/
export function provideAuthServiceMock(): Provider {
  return {
    provide: AuthService,
    useValue: {
      canWriteRuIndications: signal(true),
      canWriteSpecialHolidays: signal(true),
      canWriteExternalLinks: signal(true),
      canWriteRuFeatures: signal(true),
    },
  };
}

export function hasError(state: ReadonlyFieldState<unknown>, errorKind: string) {
  return state.errors().some((error) => error.kind === errorKind);
}
