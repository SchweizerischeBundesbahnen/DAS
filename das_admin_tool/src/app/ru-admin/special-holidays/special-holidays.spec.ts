import { ComponentFixture, TestBed } from '@angular/core/testing';
import { provideAuthServiceMock } from '~src/testing/utils';
import { SpecialHolidayService } from './special-holiday.service';
import { SpecialHolidays } from './special-holidays';

const specialHolidayServiceMock = {
  specialHolidaysResource: new Proxy({}, { get: () => vi.fn() }),
};

describe('SpecialHolidays', () => {
  let component: SpecialHolidays;
  let fixture: ComponentFixture<SpecialHolidays>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [SpecialHolidays],
      providers: [
        provideAuthServiceMock(),
        { provide: SpecialHolidayService, useValue: specialHolidayServiceMock },
      ],
    }).compileComponents();

    fixture = TestBed.createComponent(SpecialHolidays);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
