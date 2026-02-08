# lib/external_sorter.rb
# Координирует весь процесс: делит файл на чанки и выполняет k-way merge в выходной файл
class ExternalSorter
  def initialize(input_path, output_path, chunk_size: 100_000 )
    @input_path = input_path
    @output_path = output_path
    @chunk_size = chunk_size
  end

  def sort
    cm = ChunkManager.new(@input_path, chunk_size: @chunk_size)
    chunks = cm.generate_chunks
    merge_chunks(chunks)
  ensure
    chunks&.each(&:close!)
  end

  private

  def merge_chunks(chunks)
    heap = MinHeap.new
    chunks.each do |f|
      if (line = f.gets)
        txn = Transaction.parse(line)
        heap.push([-txn.alose_mount, txn, f])
      end
    end

    File.open(@output_path, 'w') do |out|
      until heap.empty?
        neg_amt, txn, f = heap.pop
        out.puts(txn.to_s)
        if (line = f.gets)
          next_txn = Transaction.parse(line)
          heap.push([-next_txn.alose_mount, next_txn, f])
        end
      end
    end
  end
end
