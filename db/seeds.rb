require "open-uri"

brokers = [
  { name: "Jane Doe", photo: "https://r2-us-west.photoai.com/1714398935-a541be560503aed34d0f240277914169-1.png", description: "Top recruiter with 120 successful placements.", score: 95 },
  { name: "Michael Johnson", photo: "https://images.pexels.com/photos/7841788/pexels-photo-7841788.jpeg", description: "Specializes in corporate hiring. 82 placements.", score: 82 },
  { name: "Emily Davis", photo: "https://media.istockphoto.com/id/1207862175/photo/portrait-of-young-cheerful-african-american-businesswoman.jpg?s=612x612&w=0&k=20&c=KIUqFhZRgrQoBKjvo-EDH7pe2nDXltnal_jHFnvhAuU=", description: "Known for networking skills and 70 placements.", score: 87 },
  { name: "Laura Martinez", photo: "https://media.easy-peasy.ai/27feb2bb-aeb4-4a83-9fb6-8f3f2a15885e/eb2a427c-1f96-47b0-a1ce-698408387a38.png", description: "Executive search specialist with 65 placements.", score: 84 },
  { name: "John Smith", photo: "https://media.easy-peasy.ai/27feb2bb-aeb4-4a83-9fb6-8f3f2a15885e/8ee5c18b-a7fb-4d96-ac48-b6a98ea43da7.png", description: "Tech recruitment expert. 90 placements this year.", score: 88 },
  { name: "James Taylor", photo: "https://upload.wikimedia.org/wikipedia/commons/1/17/JamesTaylorApr2011.jpg", description: "Focuses on remote positions. 55 placements.", score: 79 },
  { name: "Brian Wilson", photo: "https://flipperhitzz.wordpress.com/wp-content/uploads/2025/06/brian-wilson-01-gty-jef-240222_1708612876627_hpmain_16x9.jpg", description: "Healthcare recruitment specialist. 50 placements.", score: 78 },
  { name: "Alice Brown", photo: "https://r2-us-west.photoai.com/1714398935-a541be560503aed34d0f240277914169-1.png", description: "Executive search consultant. 75 placements.", score: 85 },
  { name: "Sophia Thomas", photo: "https://www.shutterstock.com/image-photo/asian-businesswoman-portrait-isolated-on-600nw-2079816676.jpg", description: "Passionate about startups and tech talent. 80 placements.", score: 86 },
  { name: "David Anderson", photo: "https://thumbs.dreamstime.com/b/portrait-handsome-senior-business-man-modern-office-grey-hait-bright-interior-69561943.jpg", description: "IT recruitment guru. 95 placements.", score: 92 },
]

brokers.each do |b|
  broker = Broker.find_or_create_by!(name: b[:name]) do |br|
    br.description = b[:description]
    br.score = b[:score]
  end

  next if broker.photo.attached?

  begin
    file = URI.open(b[:photo])
    broker.photo.attach(io: file, filename: "#{b[:name].parameterize}.png")
  rescue => e
    puts "Erro ao baixar a imagem de #{b[:name]}: #{e.message}"
  end
end


puts "Brokers created or already exist"
