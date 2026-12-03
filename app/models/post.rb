class Post < ApplicationRecord
  validates :title,
            presence: { message: "タイトルを入力してください" },
            length: { maximum: 20, message: "タイトルは20文字以内で入力してください" }

  validates :body,
            length: { maximum: 500, message: "メモは500字以内で入力してください" }

  validates :start_date,
            presence: { message: "開始日を入力してください" }

  validates :end_date,
            presence: { message: "終了日を入力してください" }

  validate :end_date_after_start_date

private

  def end_date_after_start_date
    return if start_date.blank?||end_date.blank?

    if end_date < start_date
      errors.add(:end_date, "終了日は開始日以降の日付で選択してください。")
    end
  end
end
