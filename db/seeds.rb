# --- ÖNCEKİ VERİLERİ TEMİZLE (her 'rails db:seed' komutunda sıfırlamak için) ---
# İlişkiler yüzünden ters sırada silmemiz gerekiyor:
puts "Önceki veriler temizleniyor..."
Comment.destroy_all
Profile.destroy_all
Post.destroy_all
Category.destroy_all
Author.destroy_all

# --- YENİ VERİLERİ OLUŞTUR ---
puts "Yeni veriler oluşturuluyor..."

# 1. Yazarları (Authors) Oluştur
author1 = Author.create!(name: "Ahmet Yılmaz", email: "ahmet@mail.com")
author2 = Author.create!(name: "Zeynep Kaya", email: "zeynep@mail.com")

# 2. Profilleri (Profiles) Oluştur (1'e 1 ilişki)
Profile.create!(bio: "Ahmet'in biyografisi burada.", author: author1)
Profile.create!(bio: "Zeynep'in detaylı profili.", author: author2)

# 3. Kategorileri (Categories) Oluştur
cat1 = Category.create!(name: "Teknoloji")
cat2 = Category.create!(name: "Sağlık")

# 4. Gönderileri (Posts) Oluştur (Yazar ve Kategori'ye bağlı)
post1 = Post.create!(title: "İlk Rails Yazısı", content: "Bu bir deneme yazısıdır...", author: author1, category: cat1)
Post.create!(title: "Sağlıklı Yaşam", content: "Bol su içmek önemlidir.", author: author2, category: cat2)

# 5. Yorumları (Comments) Oluştur (Yazar ve Gönderi'ye bağlı)
Comment.create!(body: "Harika bir başlangıç!", author: author2, post: post1)
Comment.create!(body: "Teşekkürler, çok faydalı.", author: author1, post: post1)


puts "-------------------------------------------"
puts "Veritabanı başarıyla tohumlandı!"
puts "#{Author.count} yazar, #{Profile.count} profil, #{Category.count} kategori, #{Post.count} gönderi, #{Comment.count} yorum oluşturuldu."