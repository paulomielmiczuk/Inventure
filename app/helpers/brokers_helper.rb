module BrokersHelper
  def broker_cover_url(broker)
    cl_image_path(
      broker.cover_image.key,
      width: 150,
      height: 150,
      crop: :thumb,
      gravity: :face
    )
  end
end
