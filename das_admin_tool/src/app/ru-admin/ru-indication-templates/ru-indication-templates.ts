import { Component, inject } from '@angular/core';
import { SbbSecondaryButton } from '@sbb-esta/lyne-angular/button';
import { SbbLoadingIndicatorCircle } from '@sbb-esta/lyne-angular/loading-indicator-circle';
import { SbbTitle } from '@sbb-esta/lyne-angular/title';
import { AuthService } from '~shared/services/auth.service';
import { RuIndicationTemplateService } from './ru-indication-template.service';
import { RuIndicationTemplatesTable } from './ru-indication-templates-table/ru-indication-templates-table';

@Component({
  selector: 'app-ru-indication-templates',
  imports: [RuIndicationTemplatesTable, SbbLoadingIndicatorCircle, SbbSecondaryButton, SbbTitle],
  templateUrl: './ru-indication-templates.html',
  styleUrl: './ru-indication-templates.css',
})
export class RuIndicationTemplates {
  protected readonly canWrite = inject(AuthService).canWriteRuIndications;
  protected readonly ruIndicationTemplatesService = inject(RuIndicationTemplateService);
  protected readonly ruIndicationTemplates =
    this.ruIndicationTemplatesService.ruIndicationTemplatesResource;
}
