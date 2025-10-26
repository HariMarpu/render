class RankCalculatorJob < ApplicationJob
  queue_as :default

  def perform(detail_id)
    detail = Detail.find(detail_id)
    detail.rank = calculate_rank(detail)
    detail.save!
  end

  private

  def calculate_rank(detail)
    if detail.age < 25
      1
    elsif detail.age < 35
      2
    else
      3
    end
  end
end
