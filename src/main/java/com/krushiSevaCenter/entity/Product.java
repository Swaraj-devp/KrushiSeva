package com.krushiSevaCenter.entity;
import java.time.LocalDate;
import java.util.HashSet;
import java.util.Set;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnore;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;


@Entity
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Table(name = "productdtls")
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    @Column(name ="id" )
    private long id;

    @Column(name="productname")
    private String productName;

    @ManyToOne
    @JoinColumn(name ="manufacture")
    @JsonBackReference
    private ManuFacture manuFacture;

    @Column(name="itemtype")
    private String itemType;

    @Column(name="packing")
    private String packing;

    @Column(name="batchno")
    private String batchNo;

    @Column(name="godown")
    private String godown;

    @Column(name = "rack")
    private String rackNo;
    
    @Column(name="openingstock")
    private long openingStock;

   
    @Column(name="expirydate")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate expiryDate;

    @Column(name="hsncode")
    private String hsnCode;

    @Column(name="purchasegst")
    private String purchaseGst;

    @Column(name="gst")
    private String gst;

    @Column(name="purchaseprice")
    private Double purchasePrice;

    @Column(name="mrp")
    private int mrp;

    @Column(name="cashprice")
    private int cashPrice;

    @Column(name="creditprice")
    private int creditPrice;

    @Column(name="wholesale")
    private int wholeSale;

    @Column(name="creditwholesale")
    private int creditWholeSale;

    @Column(name="barcode")
    private String barCode;
    
    @JsonIgnore
    @OneToMany(mappedBy = "productId", cascade = CascadeType.ALL, orphanRemoval = true)
    private Set<CustomerHistory> customerHistories = new HashSet<>();

}
