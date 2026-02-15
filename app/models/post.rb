class Post < ApplicationRecord
  validates :content, presence: true
  validate :acceptable_images
  validate :max_images

  has_many_attached :images

  has_many :likes
  has_many :likers, through: :likes
  has_many :comments

  belongs_to :author, class_name: "User"

  private

  def acceptable_images
    return unless images.attached?

    images.each do |image|
      unless image.content_type.in?(%w[image/jpeg image/png image/webp/ image/gif])
        errors.add(:images, "must be JPEG, PNG, WEBP or GIF")
      end

      if image.byte_size > 5.megabytes
        errors.add(:images, "each image should be ≤ 5MB")
      end
    end
  end

  def max_images
    errors.add(:images, "count should not exceed 4") if images.count > 4
  end
end
