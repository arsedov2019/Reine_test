# lib/chunk_manager.rb
# Отвечает за чтение входного файла, формирование и сортировку чанков, запись во временные файлы
require 'tempfile'
class ChunkManager
  attr_reader :chunks

  def initialize(input_path, chunk_size: 100_000)
    @input_path = input_path
    @chunk_size = chunk_size
    @chunks = []
  end

  def generate_chunks
    buffer = []
    File.open(@input_path, 'r') do |file|
      file.each_line do |line|
        buffer << Transaction.parse(line)
        if buffer.size >= @chunk_size
          @chunks << write_chunk(buffer)
          buffer.clear
        end
      end
    end
    @chunks << write_chunk(buffer) unless buffer.empty?
    @chunks
  end

  private

  def write_chunk(transactions)
    Quicksort.sort!(transactions)
    tmp = Tempfile.new('chunk')
    transactions.each { |t| tmp.puts(t.to_s) }
    tmp.flush
    tmp.rewind
    tmp
  end
end
