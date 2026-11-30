import { HttpClient, httpResource } from '@angular/common/http';
import { inject, Service } from '@angular/core';
import { Observable } from 'rxjs';
import { ApiResponse } from '~shared/models/api-response.model';
import { Auditable } from '~shared/models/auditable.model';
import { DateString } from '~shared/utils/date.util';
import { environment } from '~src/environments/environment';

export interface RuIndicationLanguageContent {
  title: string;
  text?: string;
}

export interface RuIndicationTemplate extends Auditable {
  id?: number;
  category: string;
  de?: RuIndicationLanguageContent;
  fr?: RuIndicationLanguageContent;
  it?: RuIndicationLanguageContent;
}

export type TrainNumberParity = 'ANY' | 'EVEN' | 'ODD';

export interface RuIndicationTrainNumberFilter {
  expression: string;
  parity: TrainNumberParity;
}

export type DayOfWeek =
  'MONDAY' | 'TUESDAY' | 'WEDNESDAY' | 'THURSDAY' | 'FRIDAY' | 'SATURDAY' | 'SUNDAY';

export interface RuIndicationPeriod {
  validFrom: DateString;
  validTo: DateString;
  weekdays?: DayOfWeek[];
}

export interface RuIndicationScope {
  companies: string[];
  operationalTrainNumberFilters?: RuIndicationTrainNumberFilter[];
  tafTapLocationReferences?: string[];
}

export interface RuIndicationContent {
  category?: string;
  de?: RuIndicationLanguageContent;
  fr?: RuIndicationLanguageContent;
  it?: RuIndicationLanguageContent;
}

export interface RuIndication extends Auditable {
  id?: number;
  status?: RuIndicationStatus;
  content: RuIndicationContent;
  scope: RuIndicationScope;
  periods: RuIndicationPeriod[];
}

export type RuIndicationStatus = 'INACTIVE' | 'ACTIVE' | 'EXPIRED';

export const RU_INDICATION_STATUS_LABELS = (): { value: RuIndicationStatus; label: string }[] => [
  {
    value: 'ACTIVE',
    label: $localize`:@@ru_indication_status_label_active:Aktiv`,
  },
  {
    value: 'INACTIVE',
    label: $localize`:@@ru_indication_status_label_inactive:Inaktiv`,
  },
  {
    value: 'EXPIRED',
    label: $localize`:@@ru_indication_status_label_expired:Abgelaufen`,
  },
];
export type RuIndicationApiResponse = ApiResponse<RuIndication>;

export type RuIndicationTemplateApiResponse = ApiResponse<RuIndicationTemplate>;

export type ScheduleType = 'SUNDAY_SCHEDULE' | 'MONDAY_SCHEDULE';

export const SCHEDULE_TYPE_LABELS = (): { value: ScheduleType; label: string }[] => [
  { value: 'SUNDAY_SCHEDULE', label: $localize`:@@special_holidays_schedule_type_sunday:Sonntag` },
  { value: 'MONDAY_SCHEDULE', label: $localize`:@@special_holidays_schedule_type_monday:Montag` },
];

export interface SpecialHoliday extends Auditable {
  id?: number;
  name: string;
  date: DateString;
  scheduleType: ScheduleType;
  companies: string[];
}

export type SpecialHolidayApiResponse = ApiResponse<SpecialHoliday>;

interface ExternalLinkContent {
  title: string;
  link: string;
}

export interface ExternalLink extends Auditable {
  id?: number;
  companies: string[];
  de?: ExternalLinkContent;
  fr?: ExternalLinkContent;
  it?: ExternalLinkContent;
}

export type ExternalLinkApiResponse = ApiResponse<ExternalLink>;

export type RuFeatureKey =
  | 'WARNAPP'
  | 'CUSTOMER_ORIENTED_DEPARTURE_PROCESS'
  | 'CHECKLIST_DEPARTURE_PROCESS'
  | 'DISPLAY_PLANNED_TIME_DEVIATION'
  | 'DISPLAY_BRAKE_LOAD_SLIP_BRAKE_DETAILS'
  | 'TRAIN_SERIES_N_AVAILABLE';

export const RU_FEATURE_KEY_LABELS = (): { value: RuFeatureKey; label: string }[] => [
  {
    value: 'WARNAPP',
    label: $localize`:@@ru_feature_toggles_key_label_warnapp:Warnfunktion geschlossenes Signal`,
  },
  {
    value: 'CUSTOMER_ORIENTED_DEPARTURE_PROCESS',
    label: $localize`:@@ru_feature_toggles_key_label_customer_oriented_departure_process:Kundenorientierter Abfahrprozess (KoA)`,
  },
  {
    value: 'CHECKLIST_DEPARTURE_PROCESS',
    label: $localize`:@@ru_feature_toggles_key_label_checklist_departure_process:Checkliste Abfahrprozess`,
  },
  {
    value: 'DISPLAY_PLANNED_TIME_DEVIATION',
    label: $localize`:@@ru_feature_toggles_key_label_display_planned_time_deviation:Planzeitabweichung`,
  },
  {
    value: 'DISPLAY_BRAKE_LOAD_SLIP_BRAKE_DETAILS',
    label: $localize`:@@ru_feature_toggles_key_label_display_brake_load_slip_brake_details:Bremsdetails`,
  },
  {
    value: 'TRAIN_SERIES_N_AVAILABLE',
    label: $localize`:@@ru_feature_toggles_key_label_train_series_n_available:Zugreihe N verfügbar`,
  },
];

export interface RuFeature extends Auditable {
  id?: number;
  companyCode: string;
  key: RuFeatureKey;
  enabled: boolean;
}

export type RuFeatureApiResponse = ApiResponse<RuFeature>;

@Service()
export class RuAdminApi {
  private readonly httpClient = inject(HttpClient);
  private readonly ruIndicationsUrl = `${environment.backendUrl}/ruindications`;
  readonly ruIndications = httpResource<RuIndicationApiResponse>(() => this.ruIndicationsUrl);
  private readonly ruIndicationTemplatesUrl = `${environment.backendUrl}/ruindication-templates`;
  readonly ruIndicationTemplates = httpResource<RuIndicationTemplateApiResponse>(
    () => this.ruIndicationTemplatesUrl,
  );
  private readonly specialHolidaysUrl = `${environment.backendUrl}/special-holidays`;
  readonly specialHolidays = httpResource<SpecialHolidayApiResponse>(() => this.specialHolidaysUrl);
  private readonly externalLinksUrl = `${environment.backendUrl}/external-links`;
  readonly externalLinks = httpResource<ExternalLinkApiResponse>(() => this.externalLinksUrl);
  private readonly ruFeaturesUrl = `${environment.backendUrl}/rufeatures`;
  readonly ruFeatures = httpResource<RuFeatureApiResponse>(() => this.ruFeaturesUrl);

  postRuIndicationTemplate(
    ruIndicationTemplate: RuIndicationTemplate,
  ): Observable<RuIndicationTemplateApiResponse> {
    return this.httpClient.post<RuIndicationTemplateApiResponse>(
      this.ruIndicationTemplatesUrl,
      ruIndicationTemplate,
    );
  }

  putRuIndicationTemplate(
    id: number,
    ruIndicationTemplate: RuIndicationTemplate,
  ): Observable<RuIndicationTemplateApiResponse> {
    return this.httpClient.put<RuIndicationTemplateApiResponse>(
      `${this.ruIndicationTemplatesUrl}/${id}`,
      ruIndicationTemplate,
    );
  }

  deleteAllRuIndicationTemplate(ids: number[]): Observable<void> {
    return this.httpClient.delete<void>(this.ruIndicationTemplatesUrl, { body: { ids } });
  }

  postSpecialHoliday(specialHoliday: SpecialHoliday): Observable<SpecialHolidayApiResponse> {
    return this.httpClient.post<SpecialHolidayApiResponse>(this.specialHolidaysUrl, specialHoliday);
  }

  putSpecialHoliday(
    id: number,
    specialHoliday: SpecialHoliday,
  ): Observable<SpecialHolidayApiResponse> {
    return this.httpClient.put<SpecialHolidayApiResponse>(
      `${this.specialHolidaysUrl}/${id}`,
      specialHoliday,
    );
  }

  deleteAllSpecialHolidays(ids: number[]): Observable<void> {
    return this.httpClient.delete<void>(this.specialHolidaysUrl, { body: { ids } });
  }

  postRuIndication(ruIndication: RuIndication): Observable<RuIndicationApiResponse> {
    return this.httpClient.post<RuIndicationApiResponse>(this.ruIndicationsUrl, ruIndication);
  }

  putRuIndication(id: number, ruIndication: RuIndication): Observable<RuIndicationApiResponse> {
    return this.httpClient.put<RuIndicationApiResponse>(
      `${this.ruIndicationsUrl}/${id}`,
      ruIndication,
    );
  }

  deleteAllRuIndications(ids: number[]) {
    return this.httpClient.delete<void>(this.ruIndicationsUrl, { body: { ids } });
  }

  postExternalLink(externalLink: ExternalLink): Observable<ExternalLinkApiResponse> {
    return this.httpClient.post<ExternalLinkApiResponse>(this.externalLinksUrl, externalLink);
  }

  putExternalLink(id: number, externalLink: ExternalLink): Observable<ExternalLinkApiResponse> {
    return this.httpClient.put<ExternalLinkApiResponse>(
      `${this.externalLinksUrl}/${id}`,
      externalLink,
    );
  }

  deleteExternalLinksByIds(ids: number[]): Observable<void> {
    return this.httpClient.delete<void>(this.externalLinksUrl, { body: { ids } });
  }

  postRuFeature(ruFeature: RuFeature): Observable<RuFeatureApiResponse> {
    return this.httpClient.post<RuFeatureApiResponse>(this.ruFeaturesUrl, ruFeature);
  }

  putRuFeature(id: number, ruFeature: RuFeature): Observable<RuFeatureApiResponse> {
    return this.httpClient.put<RuFeatureApiResponse>(`${this.ruFeaturesUrl}/${id}`, ruFeature);
  }

  deleteRuFeaturesByIds(ids: number[]): Observable<void> {
    return this.httpClient.delete<void>(this.ruFeaturesUrl, { body: { ids } });
  }
}
