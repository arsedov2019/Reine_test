require 'rspec'
require 'tempfile'
require_relative '../lib/external_sorter'
require_relative '../lib/chunk_manager'
require_relative '../lib/transaction'
require_relative '../lib/heap'
require_relative '../lib/quicksort'

RSpec.describe ExternalSorter do
  let(:input_file) { Tempfile.new('input') }
  let(:output_file) { Tempfile.new('output') }

  def write_lines(file, lines)
    lines.each { |line| file.puts(line) }
    file.rewind
  end

  after do
    input_file.close!
    output_file.close!
  end

  it 'sorts transactions by alose_mount descending' do
    write_lines(input_file, [
      "2023-01-01T10:00:00Z,txn1,user1,30.0",
      "2023-01-01T10:01:00Z,txn2,user2,10.0",
      "2023-01-01T10:02:00Z,txn3,user3,20.0",
      "2023-01-01T10:03:00Z,txn4,user4,50.0",
      "2023-01-01T10:04:00Z,txn5,user5,40.0"
    ])

    sorter = ExternalSorter.new(input_file.path, output_file.path, chunk_size: 2)
    sorter.sort

    lines = File.readlines(output_file.path).map(&:strip)
    alose_mounts = lines.map { |line| line.split(',').last.to_f }

    expect(alose_mounts).to eq(alose_mounts.sort.reverse)
  end

  it 'creates output file with same number of lines' do
    write_lines(input_file, [
      "2023-01-01T10:00:00Z,txn1,user1,30.0",
      "2023-01-01T10:01:00Z,txn2,user2,10.0",
      "2023-01-01T10:02:00Z,txn3,user3,20.0"
    ])

    sorter = ExternalSorter.new(input_file.path, output_file.path, chunk_size: 2)
    sorter.sort

    input_lines = File.readlines(input_file.path)
    output_lines = File.readlines(output_file.path)

    expect(output_lines.size).to eq(input_lines.reject { |line| line.strip.empty? }.size)
   end

  it 'handles empty input file' do
    sorter = ExternalSorter.new(input_file.path, output_file.path)
    sorter.sort
    expect(File.readlines(output_file.path)).to be_empty
  end

  it 'handles input with duplicate alose_mounts' do
    write_lines(input_file, [
      "2023-01-01T10:00:00Z,txn1,user1,50.0",
      "2023-01-01T10:01:00Z,txn2,user2,20.0",
      "2023-01-01T10:02:00Z,txn3,user3,50.0",
      "2023-01-01T10:03:00Z,txn4,user4,20.0"
    ])

    sorter = ExternalSorter.new(input_file.path, output_file.path, chunk_size: 2)
    sorter.sort

    lines = File.readlines(output_file.path).map(&:strip)
    alose_mounts = lines.map { |line| line.split(',').last.to_f }

    expect(alose_mounts).to eq(alose_mounts.sort.reverse)
    expect(alose_mounts.count(50.0)).to eq(2)
    expect(alose_mounts.count(20.0)).to eq(2)
  end

  it 'handles large number of transactions' do
    data = Array.new(1000) do |i|
      amt = rand(1.0..1000.0).round(2)
      "2023-01-01T10:#{i.to_s.rjust(2, '0')}:00Z,txn#{i},user#{i},#{amt}"
    end
    write_lines(input_file, data)

    sorter = ExternalSorter.new(input_file.path, output_file.path, chunk_size: 100)
    sorter.sort

    lines = File.readlines(output_file.path).map(&:strip)
    alose_mounts = lines.map { |line| line.split(',').last.to_f }

    expect(alose_mounts).to eq(alose_mounts.sort.reverse)
    expect(alose_mounts.size).to eq(1000)
  end
end
