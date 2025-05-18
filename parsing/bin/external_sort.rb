#!/usr/bin/env ruby
# bin/external_sort.rb
# Точка входа: собирает зависимости и запускает сортировку по переданным аргументам

require_relative '../lib/transaction'
require_relative '../lib/quicksort'
require_relative '../lib/heap'
require_relative '../lib/chunk_manager'
require_relative '../lib/external_sorter'

if ARGV.size != 2
  puts "Usage: #{$PROGRAM_NAME} input_file output_file"
  exit 1
end

input, output = ARGV
ExternalSorter.new(input, output).sort
puts "Sorted output written to #{output}"
