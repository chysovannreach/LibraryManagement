package com.librarymanagement.book;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record BookRequest(
        @NotBlank @Size(max = 200) String title,
        @NotBlank @Size(max = 120) String author,
        @NotBlank @Size(max = 80) String category,
        @Size(max = 32) String isbn,
        @Min(0) int copies) {

    public Book toBook() {
        return new Book(title.trim(), author.trim(), category.trim(),
                isbn == null ? "" : isbn.trim(), copies);
    }
}
