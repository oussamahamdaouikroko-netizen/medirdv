CREATE TABLE wilayas (
  code INTEGER PRIMARY KEY CHECK(code BETWEEN 1 AND 58),
  name_en TEXT NOT NULL,
  name_fr TEXT NOT NULL,
  name_ar TEXT NOT NULL,
  active INTEGER NOT NULL DEFAULT 1
);
INSERT INTO wilayas(code,name_en,name_fr,name_ar) VALUES
(1,'Adrar','Adrar','أدرار'),(2,'Chlef','Chlef','الشلف'),(3,'Laghouat','Laghouat','الأغواط'),(4,'Oum El Bouaghi','Oum El Bouaghi','أم البواقي'),(5,'Batna','Batna','باتنة'),(6,'Béjaïa','Béjaïa','بجاية'),(7,'Biskra','Biskra','بسكرة'),(8,'Béchar','Béchar','بشار'),(9,'Blida','Blida','البليدة'),(10,'Bouira','Bouira','البويرة'),(11,'Tamanrasset','Tamanrasset','تمنراست'),(12,'Tébessa','Tébessa','تبسة'),(13,'Tlemcen','Tlemcen','تلمسان'),(14,'Tiaret','Tiaret','تيارت'),(15,'Tizi Ouzou','Tizi Ouzou','تيزي وزو'),(16,'Algiers','Alger','الجزائر'),(17,'Djelfa','Djelfa','الجلفة'),(18,'Jijel','Jijel','جيجل'),(19,'Sétif','Sétif','سطيف'),(20,'Saïda','Saïda','سعيدة'),(21,'Skikda','Skikda','سكيكدة'),(22,'Sidi Bel Abbès','Sidi Bel Abbès','سيدي بلعباس'),(23,'Annaba','Annaba','عنابة'),(24,'Guelma','Guelma','قالمة'),(25,'Constantine','Constantine','قسنطينة'),(26,'Médéa','Médéa','المدية'),(27,'Mostaganem','Mostaganem','مستغانم'),(28,'M’Sila','M’Sila','المسيلة'),(29,'Mascara','Mascara','معسكر'),(30,'Ouargla','Ouargla','ورقلة'),(31,'Oran','Oran','وهران'),(32,'El Bayadh','El Bayadh','البيض'),(33,'Illizi','Illizi','إليزي'),(34,'Bordj Bou Arréridj','Bordj Bou Arréridj','برج بوعريريج'),(35,'Boumerdès','Boumerdès','بومرداس'),(36,'El Tarf','El Tarf','الطارف'),(37,'Tindouf','Tindouf','تندوف'),(38,'Tissemsilt','Tissemsilt','تيسمسيلت'),(39,'El Oued','El Oued','الوادي'),(40,'Khenchela','Khenchela','خنشلة'),(41,'Souk Ahras','Souk Ahras','سوق أهراس'),(42,'Tipaza','Tipaza','تيبازة'),(43,'Mila','Mila','ميلة'),(44,'Aïn Defla','Aïn Defla','عين الدفلى'),(45,'Naâma','Naâma','النعامة'),(46,'Aïn Témouchent','Aïn Témouchent','عين تموشنت'),(47,'Ghardaïa','Ghardaïa','غرداية'),(48,'Relizane','Relizane','غليزان'),(49,'Timimoun','Timimoun','تيميمون'),(50,'Bordj Badji Mokhtar','Bordj Badji Mokhtar','برج باجي مختار'),(51,'Ouled Djellal','Ouled Djellal','أولاد جلال'),(52,'Béni Abbès','Béni Abbès','بني عباس'),(53,'In Salah','In Salah','عين صالح'),(54,'In Guezzam','In Guezzam','عين قزام'),(55,'Touggourt','Touggourt','تقرت'),(56,'Djanet','Djanet','جانت'),(57,'El M’Ghair','El M’Ghair','المغير'),(58,'El Meniaa','El Meniaa','المنيعة');
INSERT INTO specialties(slug,name_en,name_fr,name_ar,description,icon,sort_order) VALUES
('general-medicine','General Medicine','Médecine générale','الطب العام','Primary care for everyday health needs.','stethoscope',1),
('dentistry','Dentistry','Dentisterie','طب الأسنان','Dental care and oral health.','smile',2),
('ophthalmology','Ophthalmology','Ophtalmologie','طب العيون','Eye health and vision care.','eye',3),
('cardiology','Cardiology','Cardiologie','أمراض القلب','Heart and cardiovascular care.','heart',4),
('dermatology','Dermatology','Dermatologie','الأمراض الجلدية','Medical care for skin, hair and nails.','scan-face',5),
('pediatrics','Pediatrics','Pédiatrie','طب الأطفال','Healthcare for infants, children and adolescents.','baby',6),
('gynecology','Gynecology','Gynécologie','أمراض النساء','Women’s reproductive health.','flower',7),
('obstetrics','Obstetrics','Obstétrique','التوليد','Pregnancy and childbirth care.','heart-pulse',8),
('neurology','Neurology','Neurologie','طب الأعصاب','Care for disorders of the nervous system.','brain',9),
('orthopedics','Orthopedics','Orthopédie','جراحة العظام','Bone, joint and musculoskeletal care.','bone',10),
('ent','ENT','ORL','الأنف والأذن والحنجرة','Ear, nose and throat care.','ear',11),
('urology','Urology','Urologie','المسالك البولية','Urinary tract and urological care.','activity',12),
('endocrinology','Endocrinology','Endocrinologie','الغدد الصماء','Hormone and endocrine system care.','microscope',13),
('gastroenterology','Gastroenterology','Gastro-entérologie','أمراض الجهاز الهضمي','Digestive system care.','stethoscope',14),
('psychiatry','Psychiatry','Psychiatrie','الطب النفسي','Medical mental health care.','brain',15),
('psychology','Psychology','Psychologie','علم النفس','Psychological assessment and support.','messages-square',16),
('pulmonology','Pulmonology','Pneumologie','أمراض الرئة','Lung and respiratory care.','wind',17),
('rheumatology','Rheumatology','Rhumatologie','أمراض الروماتيزم','Joint and autoimmune condition care.','accessibility',18),
('nephrology','Nephrology','Néphrologie','أمراض الكلى','Kidney health and disease care.','droplets',19),
('oncology','Oncology','Oncologie','طب الأورام','Cancer diagnosis and treatment care.','ribbon',20),
('radiology','Radiology','Radiologie','الأشعة','Medical imaging and diagnostic services.','scan',21),
('physiotherapy','Physiotherapy','Kinésithérapie','العلاج الطبيعي','Movement rehabilitation and physical therapy.','person-standing',22),
('nutrition','Nutrition','Nutrition','التغذية','Nutrition guidance and clinical dietetics.','apple',23),
('allergology','Allergology','Allergologie','الحساسية','Allergy and immune response care.','flower-2',24),
('internal-medicine','Internal Medicine','Médecine interne','الطب الباطني','Adult internal medicine and complex conditions.','stethoscope',25),
('surgery','Surgery','Chirurgie','الجراحة','Surgical consultations and care.','syringe',26),
('aesthetic-medicine','Aesthetic Medicine','Médecine esthétique','الطب التجميلي','Aesthetic and skin-focused medical care.','sparkles',27);
