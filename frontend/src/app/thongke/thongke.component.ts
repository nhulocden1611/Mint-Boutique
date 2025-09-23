import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule, ReactiveFormsModule } from '@angular/forms';
import Chart from 'chart.js/auto';
import {
  ThongKeService, ThongKeResponse, ThongKeThangResponse, ThongKeThangNayResponse,
  ThongKeHomNayResponse, TopSanPhamResponse
} from './thongke.service';

@Component({
  selector: 'app-thongke',
  standalone: true,
  imports: [CommonModule, FormsModule, ReactiveFormsModule],
  templateUrl: './thongke.component.html',
  styleUrls: ['./thongke.component.css'],
})
export class ThongkeComponent implements OnInit {
  thongKeData: ThongKeResponse | null = null;
  selectedType: string = '';
  chart: any;
  pieChart: any;
  topSanPhamData: TopSanPhamResponse[] = [];
  page: number = 0;
  size: number = 3;
  selectedMonth: number = new Date().getMonth() + 1;
  selectedYear: number = new Date().getFullYear();
  months: { value: number, label: string }[] = [
    { value: 0, label: 'Chọn tháng' },
    ...Array.from({ length: 12 }, (_, i) => ({
      value: i + 1,
      label: `Tháng ${i + 1}`
    }))
  ];

  years: number[] = [];
  topProductMonth: number = new Date().getMonth() + 1;
  topProductYear: number = new Date().getFullYear();
  isMonthDisabled: boolean = true;

  // Bộ lọc tùy chỉnh
  startDate: string | null = null;
  endDate: string | null = null;
  errorMessage: string | null = null;

  // Top sản phẩm theo khoảng ngày
  topStartDate: string | null = null;
  topEndDate: string | null = null;
  topPage: number = 0;
  topSize: number = 5;
  selectedTopType: string = '';
  daApDungTuyChinh: boolean = false;

  constructor(private thongKeService: ThongKeService) { }

  ngOnInit(): void {
    this.isMonthDisabled = true;
    this.loadThongKe(this.selectedType);
    this.loadTopSanPhamThangNay();
    this.onMonthChange()
  }

  loadThongKe(type: string): void {
    this.selectedType = type;
    this.thongKeData = null;
    this.loadBieuDoNam();
    this.destroyChart();

    const currentMonth = new Date().getMonth() + 1;
    const currentYear = new Date().getFullYear();

    if (type === 'Hôm nay' || type === 'Tất cả') {
      this.selectedMonth = currentMonth;
      this.selectedYear = currentYear;
    }

    if (type === 'Hôm nay') {
      this.thongKeService.thongKeTongQuan(type).subscribe(data => {
        this.thongKeData = data;
        this.loadBieuDoHomNay();
      });
    } else if (type === 'Tất cả') {
      this.thongKeService.thongKeTongQuan(type).subscribe(data => {
        this.thongKeData = data;
        this.loadBieuDoNam();
      });
    } else {
      this.onMonthChange();
    }
  }

  onMonthClick(): void {
    if (this.selectedMonth === new Date().getMonth() + 1 && this.selectedYear === new Date().getFullYear()) {
      this.onMonthChange();
    }
  }

  onYearClick(): void {
    if (this.selectedYear === new Date().getFullYear()) {
      this.onYearChange();
    }
  }

  onMonthSelectClick(): void {
    const currentMonth = new Date().getMonth() + 1;
    const currentYear = new Date().getFullYear();
    if (this.topProductMonth === currentMonth && this.topProductYear === currentYear) {
      this.loadTopSanPhamThangNay();
    }
  }

  onYearSelectClick(): void {
    const currentYear = new Date().getFullYear();
    if (this.topProductYear === currentYear) {
      this.loadTopSanPhamNamNay();
    }
  }

  onMonthChange(): void {
    this.selectedType = '';
    if (this.selectedType === 'Hôm nay' || this.selectedMonth === 0) {
      this.destroyChart();
      return;
    }

    this.thongKeService.getThongKeTongQuan(this.selectedMonth, this.selectedYear).subscribe(
      (data: ThongKeResponse) => {
        this.thongKeData = data;
      },
      (error) => {
        console.error('Lỗi khi lấy thống kê tổng quan theo tháng và năm:', error);
      }
    );

    this.thongKeService.thongKeTungNgayTrongThang(this.selectedMonth, this.selectedYear).subscribe(
      (data: ThongKeThangNayResponse[]) => {
        if (!data || data.length === 0 || !data.some(item => item.tongDoanhThu > 0)) {
          this.destroyChart();
          return;
        }
        const labels = data.map((item) => `Ngày ${item.ngay}`);
        const values = data.map((item) => item.tongDoanhThu);
        this.renderChart(labels, values, 'Doanh thu từng ngày trong tháng');
      },
      (error) => {
        this.thongKeData = { soHoaDon: 0, tongDoanhThu: 0, soKhachHang: 0 };
        this.destroyChart();
        console.error('Lỗi khi lấy dữ liệu doanh thu ngày trong tháng:', error);
      }
    );
  }

  onYearChange(): void {
    this.selectedType = '';
    this.selectedMonth = 0;
    this.isMonthDisabled = false;
    this.thongKeService.thongKeTungThangNam(this.selectedYear).subscribe(
      (data: ThongKeThangResponse[]) => {
        if (!data || data.length === 0 || !data.some(item => item.tongDoanhThu > 0)) {
          this.destroyChart();
          return;
        }
        const labels: string[] = [];
        const values: number[] = new Array(12).fill(0);

        data.forEach((item) => {
          values[item.thang - 1] = item.tongDoanhThu;
        });

        for (let i = 1; i <= 12; i++) {
          labels.push(`Tháng ${i}`);
        }

        this.renderChart(labels, values, 'Doanh thu từng tháng');
      },
      (error) => {
        console.error('Lỗi khi lấy dữ liệu từng tháng:', error);
      }
    );

    this.thongKeService.getThongKeTongQuan(0, this.selectedYear).subscribe(
      (data: ThongKeResponse) => {
        this.thongKeData = data;
      },
      (error) => {
        console.error('Lỗi khi lấy thống kê tổng quan theo năm:', error);
      }
    );
  }

  loadBieuDoHomNay(): void {
    this.thongKeService.thongKeHomNay().subscribe(
      (data: ThongKeHomNayResponse) => {
        if (!data || data.tongDoanhThu === 0) {
          this.destroyChart();
          return;
        }
        const labels = ['Ngày hôm nay'];
        const values = [data.tongDoanhThu];
        this.renderChart(labels, values, 'Doanh thu hôm nay');
      },
      (error) => {
        console.error('Lỗi khi lấy dữ liệu doanh thu hôm nay:', error);
      }
    );
  }

  loadBieuDoNam(): void {
    this.thongKeService.thongKeTungNam().subscribe(
      (data: ThongKeThangResponse[]) => {
        if (!data || data.length === 0 || !data.some(item => item.tongDoanhThu > 0)) {
          this.destroyChart();
          return;
        }
        const labels = data.map((item) => `Năm ${item.thang}`);
        const values = data.map((item) => item.tongDoanhThu);
        this.years = Array.from(new Set(data.map(item => item.thang)));
        this.renderChart(labels, values, 'Doanh thu từng năm');
      },
      (error) => {
        console.error('Lỗi khi lấy dữ liệu từng năm:', error);
      }
    );
  }

  // --- Biểu đồ cột (màu hồng nhạt) ---
  renderChart(labels: string[], data: number[], label: string): void {
    this.destroyChart();
    if (!data.some(value => value > 0)) return;

    const ctx = document.getElementById('chart') as HTMLCanvasElement;
    if (!ctx) return;

    this.chart = new Chart(ctx, {
      type: 'bar',
      data: {
        labels: labels,
        datasets: [
          {
            label: label,
            data: data,
            backgroundColor: 'rgba(255, 99, 132, 0.6)', // Hồng nhạt
            borderColor: 'rgba(255, 99, 132, 1)',
            borderWidth: 1,
          },
        ],
      },
      options: {
        responsive: true,
        scales: { y: { beginAtZero: true } },
        plugins: { legend: { display: true } },
      },
    });
  }

  destroyChart(): void {
    if (this.chart) {
      this.chart.destroy();
      this.chart = null;
    }
  }

  loadTopSanPhamHomNay(): void {
    this.selectedTopType = '';
    this.daApDungTuyChinh = false;
    this.topProductMonth = new Date().getMonth() + 1;
    this.topProductYear = new Date().getFullYear();
    this.thongKeService.topSanPhamHomNay(this.page, this.size).subscribe(
      (data: TopSanPhamResponse[]) => {
        this.topSanPhamData = data;
        this.renderPieChart();
      }
    );
  }

  loadTopSanPhamThangNay(): void {
    this.selectedTopType = '';
    this.thongKeService.topSanPhamTheoThangVaNam(this.topProductMonth, this.topProductYear, this.page, this.size).subscribe(
      (data: TopSanPhamResponse[]) => {
        this.topSanPhamData = data;
        this.renderPieChart();
      }
    );
  }

  loadTopSanPhamNamNay(): void {
    this.selectedTopType = '';
    this.topProductMonth = 0;
    this.thongKeService.topSanPhamTheoNam(this.topProductYear, this.page, this.size).subscribe(
      (data: TopSanPhamResponse[]) => {
        this.topSanPhamData = data;
        this.renderPieChart();
      }
    );
  }

  loadTopSanPhamTatCa(): void {
    this.selectedTopType = '';
    this.topProductMonth = new Date().getMonth() + 1;
    this.topProductYear = new Date().getFullYear();
    this.thongKeService.topSanPhamTatCa(this.page, this.size).subscribe(
      (data: TopSanPhamResponse[]) => {
        this.topSanPhamData = data;
        this.renderPieChart();
      }
    );
  }

  // --- Biểu đồ tròn (màu pastel) ---
  renderPieChart(): void {
    if (typeof document === 'undefined') return;
    const topProducts = this.topSanPhamData.slice(0, 5);
    const otherProducts = this.topSanPhamData.slice(5);

    const labels = topProducts.map(p => p.tenSanPham);
    const data = topProducts.map(p => p.tongSoLuong);
    if (otherProducts.length > 0) {
      labels.push('Các sản phẩm khác');
      data.push(otherProducts.reduce((sum, p) => sum + p.tongSoLuong, 0));
    }

    const canvas = document.getElementById('pieChart') as HTMLCanvasElement;
    if (!canvas) return;

    if (this.pieChart) this.pieChart.destroy();

    this.pieChart = new Chart(canvas.getContext('2d')!, {
      type: 'pie',
      data: {
        labels: labels,
        datasets: [
          {
            label: 'Top sản phẩm bán chạy',
            data: data,
            backgroundColor: [
              '#FFB3BA', // Hồng pastel
              '#BAE1FF', // Xanh dương pastel
              '#BAFFC9', // Xanh lá pastel
              '#FFFFBA', // Vàng pastel
              '#FFDFBA', // Cam pastel
              '#E0E0E0'  // Xám nhạt
            ],
            borderColor: [
              '#FF6F61',
              '#4A90E2',
              '#77DD77',
              '#F4E76E',
              '#FF9F40',
              '#999999'
            ],
            borderWidth: 1,
          },
        ],
      },
      options: {
        responsive: true,
        plugins: {
          legend: { position: 'top' },
          tooltip: {
            callbacks: {
              label: (tooltipItem) => {
                const label = tooltipItem.label || '';
                const value = tooltipItem.raw;
                return `${label}: ${value} sản phẩm`;
              },
            },
          },
        },
      },
    });
  }

  // --- Bộ lọc tùy chỉnh ---
  handleTypeChange(type: string): void {
    this.selectedType = type;
    if (type !== 'Tùy chỉnh') {
      this.loadThongKe(type);
    } else {
      this.destroyChart();
      this.thongKeData = null;
    }
  }

  isDateValid(): boolean {
    if (!this.startDate || !this.endDate) return false;
    return new Date(this.startDate) <= new Date(this.endDate);
  }

  applyCustomRange(): void {
    if (!this.isDateValid()) {
      this.errorMessage = 'Ngày bắt đầu phải trước ngày kết thúc';
      this.thongKeData = null;
      this.destroyChart();
      this.loadTopSanPhamTheoKhoangNgay();
      return;
    }

    this.errorMessage = null;
    this.thongKeService.thongKeTheoKhoangThoiGian(this.startDate!, this.endDate!).subscribe({
      next: (data) => {
        if (data && data.tongDoanhThu > 0) {
          this.thongKeData = data;
          this.renderCustomChart();
        } else {
          this.thongKeData = null;
          this.destroyChart();
        }
      },
      error: () => {
        this.errorMessage = 'Không có hóa đơn trong khoảng thời gian này';
        this.thongKeData = null;
        this.destroyChart();
      }
    });
  }

  renderCustomChart(): void {
    if (!this.thongKeData) return;
    const labels = [`${this.startDate} đến ${this.endDate}`];
    const data = [this.thongKeData.tongDoanhThu];
    this.renderChart(labels, data, 'Doanh thu theo khoảng thời gian');
  }

  loadTopSanPhamTheoKhoangNgay(): void {
    this.selectedTopType = 'Tùy chỉnh';
    if (!this.isTopDateValid()) {
      this.errorMessage = 'Vui lòng chọn khoảng ngày hợp lệ (Từ ngày ≤ Đến ngày)';
      return;
    }

    this.daApDungTuyChinh = true;
    this.resetTopSanPhamData();

    this.thongKeService.topSanPhamTheoKhoangNgay(this.topStartDate!, this.topEndDate!, this.topPage, this.topSize).subscribe({
      next: (data) => {
        this.topSanPhamData = data;
        this.renderPieChart();
        this.errorMessage = null;
      },
      error: () => {
        this.topSanPhamData = [];
        this.errorMessage = 'Không có dữ liệu trong khoảng thời gian này';
      }
    });
  }

  isTopDateValid(): boolean {
    return this.topStartDate != null && this.topEndDate != null &&
      new Date(this.topStartDate) <= new Date(this.topEndDate);
  }

  resetTopFilter(): void {
    this.topStartDate = null;
    this.topEndDate = null;
    this.loadTopSanPhamTatCa();
  }

  chonCheDoTuyChinh(): void {
    this.selectedTopType = 'Tùy chỉnh';
    this.daApDungTuyChinh = false;
    this.resetTopSanPhamData();
  }

  resetTopSanPhamData(): void {
    this.topSanPhamData = [];
    this.errorMessage = null;
    this.destroyPieChart();
  }

  destroyPieChart(): void {
    if (this.pieChart) {
      this.pieChart.destroy();
      this.pieChart = null;
    }
  }
}
