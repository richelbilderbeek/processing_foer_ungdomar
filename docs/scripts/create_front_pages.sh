#!/bin/bash

# Concatenate all Markdown files first, convert those to one PDF

build_folder=build

rm -rf "${build_folder}"
mkdir "${build_folder}"

if [ ! -d "${build_folder}" ]; then 
  echo "Error: failed to create build folder"
  exit 1
fi

cp ../front_pages/*.* "${build_folder}"
cd "${build_folder}" || exit 42

pandoc front_page_1.md -o ../../books/book_front_page_1.pdf --include-in-header=../front_page_header.tex
pandoc front_page_2.md -o ../../books/book_front_page_2.pdf --include-in-header=../front_page_header.tex
pandoc front_page_3.md -o ../../books/book_front_page_3.pdf --include-in-header=../front_page_header.tex
pandoc front_page_4.md -o ../../books/book_front_page_4.pdf --include-in-header=../front_page_header.tex
pandoc front_page_5.md -o ../../books/book_front_page_5.pdf --include-in-header=../front_page_header.tex
pandoc front_page_6.md -o ../../books/book_front_page_6.pdf --include-in-header=../front_page_header.tex
pandoc front_page_7.md -o ../../books/book_front_page_7.pdf --include-in-header=../front_page_header.tex
pandoc front_page_8.md -o ../../books/book_front_page_8.pdf --include-in-header=../front_page_header.tex
pandoc front_page_9.md -o ../../books/book_front_page_9.pdf --include-in-header=../front_page_header.tex
pandoc front_page_10.md -o ../../books/book_front_page_10.pdf --include-in-header=../front_page_header.tex

