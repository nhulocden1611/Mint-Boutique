package com.example.dreambackend.entities;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "size")
public class Size {
    @Id
    @Column(name = "id")
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(name = "ma")
    private String ma;

    @NotBlank(message = "Tên size không được để trống")
    // Regex cho phép chữ + số, không ký tự đặc biệt
    @Pattern(regexp = "^[A-Za-z0-9]+$", message = "Size chỉ được nhập chữ hoặc số (không ký tự đặc biệt)")
    @Column(name = "ten", unique = true)
    private String ten;



    @Column(name = "ngay_tao")
    private LocalDate ngayTao;

    @Column(name = "ngay_sua")
    private LocalDate ngaySua;

    @Column(name = "trang_thai")
    private int trangThai;
}
