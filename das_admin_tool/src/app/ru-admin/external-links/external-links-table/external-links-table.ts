import { SelectionModel } from '@angular/cdk/collections';
import { DatePipe } from '@angular/common';
import {
  afterNextRender,
  Component,
  computed,
  effect,
  inject,
  signal,
  viewChild,
} from '@angular/core';
import { form } from '@angular/forms/signals';
import { SbbMiniButton } from '@sbb-esta/lyne-angular/button';
import { SbbCheckbox } from '@sbb-esta/lyne-angular/checkbox';
import {
  SbbSort,
  SbbTableDataSource,
  SbbTableFilter,
  SbbTableModule,
} from '@sbb-esta/lyne-angular/table';
import { ExternalLink } from '~ru-admin/ru-admin.api';
import { TableBottomBar } from '~shared/components/table-bottom-bar/table-bottom-bar';
import { TableSearchHeader } from '~shared/components/table-search-header/table-search-header';
import { AuthService } from '~shared/services/auth.service';
import { LanguageCode, LanguageService } from '~shared/services/language.service';
import { ExternalLinkService } from '../external-link.service';

interface ExternalLinkFilter extends SbbTableFilter {
  search: string;
  language: LanguageCode;
}

@Component({
  selector: 'app-external-links-table',
  imports: [
    SbbTableModule,
    SbbCheckbox,
    SbbMiniButton,
    DatePipe,
    TableBottomBar,
    TableSearchHeader,
  ],
  templateUrl: './external-links-table.html',
  styleUrl: './external-links-table.css',
})
export class ExternalLinksTable {
  protected readonly canWrite = inject(AuthService).canWriteExternalLinks;
  private readonly externalLinkService = inject(ExternalLinkService);
  private readonly languageService = inject(LanguageService);

  protected dataSource = new SbbTableDataSource<ExternalLink, ExternalLinkFilter>();
  private readonly allColumns = [
    'select',
    'title',
    'link',
    'lastModifiedAt',
    'lastModifiedBy',
    'action',
  ];
  protected readonly columns = computed(() =>
    this.canWrite()
      ? this.allColumns
      : this.allColumns.filter((column) => column !== 'select' && column !== 'action'),
  );
  protected selection = new SelectionModel<ExternalLink>(true, []);
  protected isDeleting = false;

  protected readonly filterModel = signal({
    search: '',
    language: this.languageService.currentLanguage.path,
  });
  protected readonly filterForm = form(this.filterModel);

  private readonly externalLinksResource = this.externalLinkService.externalLinksResource;
  private readonly sort = viewChild.required<SbbSort>(SbbSort);
  private readonly bottomBar = viewChild.required(TableBottomBar);

  constructor() {
    effect(() => {
      if (this.externalLinksResource.hasValue()) {
        this.dataSource.data = this.externalLinksResource.value().data;
      }
    });
    afterNextRender(() => {
      this.dataSource.paginator = this.bottomBar().paginator();
      this.dataSource.sort = this.sort();
    });
    this.dataSource.filterPredicate = (data: ExternalLink, filter: ExternalLinkFilter) =>
      this.searchFilter(filter, data);
    this.dataSource.sortingDataAccessor = (data: ExternalLink, column: string) => {
      if (column === 'title' || column === 'link') {
        return this.currentLanguage(data)?.[column] ?? '';
      }
      return data[column as keyof ExternalLink] as string;
    };
    effect(() => {
      this.dataSource.filter = this.filterModel();
    });
  }

  protected currentLanguage(externalLink: ExternalLink) {
    return externalLink[this.filterModel().language];
  }

  protected async edit(externalLink: ExternalLink): Promise<void> {
    await this.externalLinkService.edit(externalLink);
  }

  protected async add(): Promise<void> {
    await this.externalLinkService.add();
  }

  protected isAllSelected() {
    return this.selection.selected.length === this.dataSource.filteredData.length;
  }

  protected parentToggle() {
    if (this.isAllSelected()) {
      this.selection.clear();
    } else {
      this.dataSource.filteredData.forEach((row) => this.selection.select(row));
    }
  }

  protected async deleteSelected(): Promise<void> {
    if (this.isDeleting) return;
    this.isDeleting = true;
    try {
      const deleted = await this.externalLinkService.deleteAllByIds(
        this.selection.selected.map((externalLink) => externalLink.id!),
      );
      if (deleted) this.selection.clear();
    } finally {
      this.isDeleting = false;
    }
  }

  private searchFilter(filter: ExternalLinkFilter, data: ExternalLink): boolean {
    const language = filter.language;
    if (language && !data[language]?.title) {
      return false;
    }
    const search = filter.search.toLowerCase();
    if (!search) return true;
    return (
      ((this.currentLanguage(data)?.title ?? '').toLowerCase().includes(search)
        || (this.currentLanguage(data)?.link ?? '').toLowerCase().includes(search)
        || (data.lastModifiedBy ?? '').toLowerCase().includes(search)
        || (data.lastModifiedAt ?? '').toString().toLowerCase().includes(search))
      ?? false
    );
  }
}
