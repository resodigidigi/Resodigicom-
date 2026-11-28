-- RESO DIGICOM CMS: tempel di Supabase > SQL Editor > Run
create table if not exists gallery(id bigint generated always as identity primary key,title text not null,category text,url text,image_url text,sort int default 0);
create table if not exists testimonials(id bigint generated always as identity primary key,quote text not null,author text,sort int default 0);
create table if not exists prices(id bigint generated always as identity primary key,grp text not null,name text not null,price text not null,unit text,features text,hot boolean default false,old_price text,sort int default 0);
alter table gallery enable row level security;
create policy "baca gallery" on gallery for select using (true);
create policy "tulis gallery" on gallery for all to authenticated using ((auth.jwt()->>'email')='resodigicom@gmail.com') with check ((auth.jwt()->>'email')='resodigicom@gmail.com');
alter table testimonials enable row level security;
create policy "baca testimonials" on testimonials for select using (true);
create policy "tulis testimonials" on testimonials for all to authenticated using ((auth.jwt()->>'email')='resodigicom@gmail.com') with check ((auth.jwt()->>'email')='resodigicom@gmail.com');
alter table prices enable row level security;
create policy "baca prices" on prices for select using (true);
create policy "tulis prices" on prices for all to authenticated using ((auth.jwt()->>'email')='resodigicom@gmail.com') with check ((auth.jwt()->>'email')='resodigicom@gmail.com');
insert into storage.buckets(id,name,public) values('gallery','gallery',true) on conflict do nothing;
create policy "upload gallery" on storage.objects for all to authenticated using (bucket_id='gallery' and (auth.jwt()->>'email')='resodigicom@gmail.com') with check (bucket_id='gallery' and (auth.jwt()->>'email')='resodigicom@gmail.com');
-- data awal (sama dengan isi website sekarang)
insert into gallery(title,category,url,image_url,sort) values('Prototipe DPD PA GMNI','Organisasi alumni',null,'img/gmni.jpg',1);
insert into gallery(title,category,url,image_url,sort) values('AMUK Sukajati','Organisasi masyarakat','https://amuksukajati.my.id/?i=1','img/amuk.jpg',2);
insert into gallery(title,category,url,image_url,sort) values('SMK Muhammadiyah Haurgeulis','Lembaga pendidikan','https://smkmuhammadiyahhgl.sch.id/','img/smk.jpg',3);
insert into gallery(title,category,url,image_url,sort) values('Penerbit GDN','Lembaga ekonomi','https://penerbitgdn.com/','img/gdn.jpg',4);
insert into gallery(title,category,url,image_url,sort) values('Prototipe Miftahul Huda IV','Prototipe website','https://reso-miftahulhudaivprototipe.netlify.app',null,5);
insert into gallery(title,category,url,image_url,sort) values('Prototipe KBIH','Prototipe website','https://resodigicomprototipekbih.netlify.app',null,6);
insert into gallery(title,category,url,image_url,sort) values('DPP GERAK Jakarta','Organisasi relawan','https://helpful-caramel-4d0ef5.netlify.app','img/gerak.jpg',7);
insert into testimonials(quote,author,sort) values('Website kami kini jadi rujukan resmi. Berita dan opini terbit rutin tanpa kami repot mengurusnya.','Pengurus organisasi masyarakat',1);
insert into testimonials(quote,author,sort) values('Informasi jurusan dan pendaftaran tampil rapi dan mudah ditemukan orang tua calon siswa.','Pengelola lembaga pendidikan',2);
insert into testimonials(quote,author,sort) values('Katalog dan opini penulis tersaji profesional, pembaca lebih mudah menemukan kami.','Pengelola penerbit',3);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('cm','Administrator Publikasi','Rp750.000','/bulan','Upload dan rapikan konten dari klien
Maintenance bulanan
Saran pengembangan website
Artikel atau e-book di luar paket dikenakan biaya',false,null,1);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('cm','Starter','Rp1.700.000','/bulan','3 artikel/hari (±90 konten/bulan)
Berita, artikel, dan gagasan
Brief dan usulan tema dari klien
Laporan bulanan',false,null,2);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('cm','Premium','Rp2.600.000','/bulan','5 artikel/hari (±150/bulan)
Berita, artikel, press release, e-book
E-book 2 kali sebulan
Maintenance dan pengelolaan trafik
Laporan bulanan',true,null,3);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('cm','Super','Rp4.400.000','/bulan','10 artikel/hari sesuai arahan klien
E-book setiap pekan
Video shoot 5–10 menit
3 klip video media sosial
Maintenance website dan Google Ads',false,null,4);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('web','Website Standard','Rp1.500.000 – 2.050.000',null,'Mulai dari
Domain dan hosting
Tampilan compact
Kanal gagasan/artikel
Integrasi medsos, kontak, profil, foto, video',false,null,5);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('web','Website Premium','Rp2.000.000 – 4.000.000',null,'Mulai dari
Domain dan hosting
Penyimpanan lebih besar
Desain sesuai permintaan
Kanal aspirasi dan layanan hotline',true,null,6);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('web','Website Serba Custom','Rp4.000.000 – 8.000.000',null,'Mulai dari
Domain, hosting, desain custom
Kanal iuran, donasi, pendaftaran
Publikasi file dan e-book
Integrasi AI agent, portofolio',false,null,7);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('pk','Komplit Terima Beres','Rp4.500.000',null,'Website Standard
Content management 1 bulan + pendampingan admin
Gratis perpanjangan domain tahun berikutnya
Lanjut pengelolaan Rp1.700.000/bulan',false,'Rp5.000.000',8);
insert into prices(grp,name,price,unit,features,hot,old_price,sort) values('pk','Komplit Terima Beres Premium','Rp8.500.000',null,'Website sesuai kebutuhan/custom
Domain dan hosting gratis 1 tahun
Konten Premium 1 bulan: min. 10 artikel/hari, e-book mingguan, video monolog 5–10 menit, 3 klip medsos
Lanjut pengelolaan Rp4.000.000/bulan',true,'Rp10.000.000',9);
