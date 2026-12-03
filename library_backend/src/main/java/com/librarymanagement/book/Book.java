package com.librarymanagement.book;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "books")
public class Book {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 200)
    private String title;

    @Column(nullable = false, length = 120)
    private String author;

    @Column(nullable = false, length = 80)
    private String category;

    @Column(length = 32)
    private String isbn;

    @Column(nullable = false)
    private int copies;

    protected Book() {
    }

    public Book(String title, String author, String category, String isbn, int copies) {
        this.title = title;
        this.author = author;
        this.category = category;
        this.isbn = isbn;
        this.copies = copies;
    }

    public void updateFrom(BookRequest request) {
        this.title = request.title().trim();
        this.author = request.author().trim();
        this.category = request.category().trim();
        this.isbn = request.isbn() == null ? "" : request.isbn().trim();
        this.copies = request.copies();
    }

    public Long getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getAuthor() {
        return author;
    }

    public String getCategory() {
        return category;
    }

    public String getIsbn() {
        return isbn;
    }

    public int getCopies() {
        return copies;
    }
}
