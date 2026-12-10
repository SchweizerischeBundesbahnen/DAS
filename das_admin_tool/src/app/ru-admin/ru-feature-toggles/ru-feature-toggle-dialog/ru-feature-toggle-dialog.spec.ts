import { TestBed } from '@angular/core/testing';
import { SBB_OVERLAY_DATA } from '@sbb-esta/lyne-angular/core';
import { RuFeature } from '~ru-admin/ru-admin.api';
import { Company, CompanyApi } from '~shared/services/company.api';
import { hasError, provideAuthServiceMock } from '~src/testing/utils';
import { RuFeatureToggleDialog } from './ru-feature-toggle-dialog';

const companies: Company[] = [
  { code: '1085', shortName: 'SBB' },
  { code: '1087', shortName: 'BLS' },
];

function createDialog(data?: RuFeature): RuFeatureToggleDialog {
  TestBed.configureTestingModule({
    providers: [
      provideAuthServiceMock(),
      RuFeatureToggleDialog,
      { provide: SBB_OVERLAY_DATA, useValue: data ?? null },
    ],
  });
  const companyApi = TestBed.inject(CompanyApi);
  (
    companyApi as unknown as {
      companiesResource: {
        hasValue: () => boolean;
        value: () => { data: Company[] };
        error: () => unknown;
      };
    }
  ).companiesResource = {
    hasValue: () => true,
    value: () => ({ data: companies }),
    error: vi.fn(),
  };
  return TestBed.inject(RuFeatureToggleDialog);
}

const existingRuFeature: RuFeature = {
  id: 1,
  companyCode: '1085',
  key: 'WARNAPP',
  enabled: true,
};

describe('RuFeatureToggleDialog', () => {
  it('should initialize in create mode without overlay data', () => {
    const dialog = createDialog();

    expect(dialog['dialogData']?.id).toBeFalsy();
    expect(dialog['ruFeatureToggleForm']().value()).toEqual({
      companyCode: '',
      key: 'WARNAPP',
      enabled: false,
    });
  });

  it('should initialize in edit mode and patch existing values', () => {
    const dialog = createDialog(existingRuFeature);

    expect(dialog['dialogData']?.id).toBeDefined();
    expect(dialog['ruFeatureToggleForm']().value()).toEqual({
      companyCode: '1085',
      key: 'WARNAPP',
      enabled: true,
    });
  });

  it('companyCode should be invalid when empty', () => {
    const dialog = createDialog();

    dialog['ruFeatureToggleForm'].companyCode().value.set('');

    expect(hasError(dialog['ruFeatureToggleForm'].companyCode(), 'required')).toBe(true);
  });

  it('companyCode should be valid when it matches a known company', () => {
    const dialog = createDialog();

    dialog['ruFeatureToggleForm'].companyCode().value.set('1085');

    expect(dialog['ruFeatureToggleForm'].companyCode().errors()).toEqual([]);
  });
});
