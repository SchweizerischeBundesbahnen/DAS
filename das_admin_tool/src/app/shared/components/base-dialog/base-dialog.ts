import { NgTemplateOutlet } from '@angular/common';
import { Component, computed, inject, input, signal, viewChild, viewChildren } from '@angular/core';
import { SbbActionGroup } from '@sbb-esta/lyne-angular/action-group';
import { SbbButtonModule } from '@sbb-esta/lyne-angular/button';
import { SbbDialogModule, SbbDialogRef } from '@sbb-esta/lyne-angular/dialog';
import { SbbStep, SbbStepper, SbbStepperModule } from '@sbb-esta/lyne-angular/stepper';
import { SbbTitleModule } from '@sbb-esta/lyne-angular/title';
import { SbbStepChangeEvent } from '@sbb-esta/lyne-elements/stepper.js';
import { Auditable } from '~shared/models/auditable.model';
import { ConfirmDeleteService } from '~shared/services/confirm-delete.service';
import { Audit } from '../audit/audit';

@Component({
  selector: 'app-base-dialog',
  imports: [
    NgTemplateOutlet,
    SbbStepperModule,
    SbbTitleModule,
    SbbButtonModule,
    SbbDialogModule,
    SbbActionGroup,
    Audit,
  ],
  templateUrl: './base-dialog.html',
  styleUrl: './base-dialog.css',
})
export class BaseDialog {
  private readonly dialogRef = inject(SbbDialogRef);
  private readonly confirmDeleteService = inject(ConfirmDeleteService);

  readonly dialogTitle = input.required<string>();
  readonly stepLabel = input.required<string>();
  readonly data = input<Auditable>();
  readonly saveDisabled = input.required<boolean>();
  /**
  Disables the form and hides save and delete, for users without write access to the area.
  */
  readonly readOnly = input(false);
  readonly dialogClose = input.required();
  readonly isEdit = computed(() => !!this.data());
  readonly steps = viewChildren(SbbStep);
  protected readonly stepchange = signal<SbbStepChangeEvent | undefined>(undefined);
  protected readonly isLastStep = computed(() => {
    const selectedIndex = this.stepchange()?.selectedIndex;
    if (selectedIndex === undefined) return true;
    const lastStep = this.steps().length - 1;
    return selectedIndex === lastStep;
  });
  protected readonly isStepDisabled = computed(() => {
    const step = this.stepchange()?.selectedIndex;
    return step === 0 && !this.readOnly() ? this.saveDisabled() : false;
  });
  private readonly stepper = viewChild.required(SbbStepper);

  async delete(): Promise<void> {
    if (await this.confirmDeleteService.confirm(1)) {
      this.dialogRef.close('delete');
    }
  }

  next(): void {
    this.stepper().next();
  }
}
