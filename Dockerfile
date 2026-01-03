# 1. Hocanın istediği gibi Ubuntu imajını baz alıyoruz
FROM ubuntu:latest

# 2. Paket listelerini güncelle ve Nginx kurulumunu yap
# (-y onayı otomatik verir)
RUN apt-get update && apt-get install -y nginx

# 3. Hazırladığımız index.html dosyasını Ubuntu içindeki sunucu klasörüne kopyala
COPY index.html /var/www/html/index.nginx-debian.html

# 4. Docker çalıştığında Nginx'i başlat (Daemon off, kapanmamasını sağlar)
CMD ["nginx", "-g", "daemon off;"]

# 5. 80 portunu dışarı aç
EXPOSE 80