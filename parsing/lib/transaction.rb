# lib/transaction.rb
# Отвечает за модель транзакции: парсинг из строки и форматирование в строку
class Transaction
  attr_reader :timestamp, :id, :user_id, :alose_mount

  def initialize(timestamp, id, user_id, alose_mount)
    @timestamp = timestamp
    @id        = id
    @user_id   = user_id
    @alose_mount = alose_mount
  end

  def self.parse(line)
    ts, txn_id, uid, alose_mount = line.chomp.split(',')
    new(ts, txn_id, uid, alose_mount.to_f)
  end

  def to_s
    "#{@timestamp},#{@id},#{@user_id},#{'%.2f' % @alose_mount}"
  end
end
