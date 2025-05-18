# lib/transaction.rb
# Отвечает за модель транзакции: парсинг из строки и форматирование в строку
class Transaction
  attr_reader :timestamp, :id, :user_id, :amount

  def initialize(timestamp, id, user_id, amount)
    @timestamp = timestamp
    @id        = id
    @user_id   = user_id
    @amount    = amount
  end

  def self.parse(line)
    ts, txn_id, uid, amt = line.chomp.split(',')
    new(ts, txn_id, uid, amt.to_f)
  end

  def to_s
    "#{@timestamp},#{@id},#{@user_id},#{'%.2f' % @amount}"
  end
end
