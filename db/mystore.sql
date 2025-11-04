-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: mystore
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cartID` int NOT NULL AUTO_INCREMENT,
  `userID` int DEFAULT NULL,
  `productID` int DEFAULT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`cartID`),
  KEY `userID` (`userID`),
  KEY `productID` (`productID`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `users` (`userID`),
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`productID`) REFERENCES `products` (`productID`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (41,2,6,2);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'blush'),(2,'lipstick'),(3,'sunscreen'),(4,'cushion'),(5,'eyeshadow palette'),(6,'serum'),(7,'combo');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orderdetails`
--

DROP TABLE IF EXISTS `orderdetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orderdetails` (
  `orderDetailID` int NOT NULL AUTO_INCREMENT,
  `orderID` int DEFAULT NULL,
  `productID` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`orderDetailID`),
  KEY `orderID` (`orderID`),
  KEY `productID` (`productID`),
  CONSTRAINT `orderdetails_ibfk_1` FOREIGN KEY (`orderID`) REFERENCES `orders` (`orderID`),
  CONSTRAINT `orderdetails_ibfk_2` FOREIGN KEY (`productID`) REFERENCES `products` (`productID`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orderdetails`
--

LOCK TABLES `orderdetails` WRITE;
/*!40000 ALTER TABLE `orderdetails` DISABLE KEYS */;
INSERT INTO `orderdetails` VALUES (1,1,7,1,345000.00),(2,2,10,2,998000.00),(3,3,2,1,965000.00),(4,4,7,2,345000.00),(5,4,10,2,499000.00),(6,5,7,1,345000.00),(7,5,10,2,499000.00),(8,5,2,1,965000.00),(31,18,5,2,499000.00),(32,18,6,3,689000.00),(33,18,1,1,599000.00),(34,19,25,60,350000.00);
/*!40000 ALTER TABLE `orderdetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderID` int NOT NULL AUTO_INCREMENT,
  `userID` int DEFAULT NULL,
  `orderDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `total` decimal(10,2) NOT NULL,
  `status` enum('Pending','Processing','Completed','Cancelled') DEFAULT 'Pending',
  PRIMARY KEY (`orderID`),
  KEY `userID` (`userID`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `users` (`userID`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,2,'2025-03-29 13:31:34',345000.00,'Completed'),(2,2,'2025-03-29 13:31:34',998000.00,'Completed'),(3,2,'2025-03-29 13:31:34',965000.00,'Pending'),(4,2,'2025-04-10 13:45:24',1688000.00,'Pending'),(5,2,'2025-04-10 13:52:31',2308000.00,'Pending'),(18,2,'2025-06-25 02:40:42',3664000.00,'Pending'),(19,2,'2025-06-25 02:41:49',21000000.00,'Pending');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `productID` int NOT NULL AUTO_INCREMENT,
  `productName` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL,
  `stock` int NOT NULL,
  `category_id` int DEFAULT NULL,
  PRIMARY KEY (`productID`),
  KEY `fk_category` (`category_id`),
  CONSTRAINT `fk_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Pure Desire',599000.00,'Pure Desire: Rich, long-lasting and blendable, this blushs gorgeous matte and shimmer shades are flattering on all skin tones and will leave your cheeks flushed all day long.\nHow to use:\n1. Sweet: Apply blush to the apples of your cheeks, then blend in circular motions\n2. Slightly Drunk: Apply blush to the center of your cheekbones and blend.\n3. Korean: Blend in the outer corner of your eyes and blend outward to your temples.\n4. Temples: Start in the center of your cheeks, moving outward to your cheekbones and the center of your nose.\nTip: After applying foundation, use a makeup brush to blend the blush.\nBuy this one now to create your ultimate party makeup look!','Pure Desire.webp',500,1),(2,'Juicy Lasting Tint',965000.00,'Romand Juicy Velvet Tint has an eye-catching design with a hard plastic box containing the product and the lipstick body painted in the same color. The lipstick body is round and sturdy, very photogenic with trendy bling bling filters/effects today.\nThe brush tip (applicator) is long and round like a felt-tip pen tip, making it easy for users to apply lipstick even without looking at the glasses. The number of pearl particles on each brush stroke is relatively large and can include the mixed environment below.\nThe texture of Juicy Velvet Tint is jelly gel, very easy to spread. The lipstick does not clump, is extremely comfortable, and gives a very attractive water-resistant glossy base.\nThe lipstick has the ability to retain color compatible with other colored paints. The top layer of gloss will fade after many hours, but the tint base will leave a very long-lasting color layer that is not too pink and sexy.\n- Romand Juicy Lasting Tint Glossy Lipstick with a round cylindrical body design with the same color as the lipstick inside is very beneficial for girls who are looking for lipstick color while applying lipstick\n- The soft lipstick tip makes it easier to take lipstick, avoiding lipstick outside\n- The texture of the lip gloss when gliding on the lips gives a fresh feeling, does not cause a heavy feeling on the lips\n- Because it is a tint lipstick, it has high color adhesion, keeps the color for a long time without causing a heavy feeling on the lips\n- The matte lipstick gives the lips a feeling like lotus petals, cool, charming and cute','Juicy Lasting Tint.webp',300,2),(3,'The Saem Cover Perfection',399000.00,'- The Seam Cover Perfection Tip Concealer has a fairly thick cream texture so it can cover most blemishes from dark circles to acne. The cream is quite easy to spread and blends into the skin color to create a natural beauty, the color is very suitable for the skin of Asian girls, after use, the skin does not turn yellow.\n- With its magical coverage ability and the highest sun protection index today, The Saem Cover Perfection Tip Concealer is currently very popular with Beauty Bloggers.','The Saem Cover Perfection.webp',100,4),(4,'SNOWY',450000.00,'Stir up the back-to-school season with Black Rouge with the ??????? ??????? ?????? collection. The unique, novel cushion lipstick texture combined with the luxurious nude pink design promises to \"capture the hearts\" of women. The collection is expected to become a \"fever\" in the second half of 2023 with the \"luxury - class - smoothness\" of 06 lipstick colors suitable for many different styles and makeup styles\nThe unique, novel cushion lipstick texture is inspired by mud lipstick but contains many nutrients for the lips.\nWith its penetrating powder formula, Muddish Cushion Velvet helps protect lips from harmful environmental factors, does not weigh down the lips, and allows lips to breathe easily. The velvet layer makes lips soft and plump, creating a comfortable feeling thanks to the super light foundation.','SNOWY.webp',700,2),(5,'VEECCI',499000.00,'- Features: 1. Using natural mineral ingredients, no pores, longer lasting makeup, finer powder, and no wrinkles.\n2. 01/No fading 02/No false white 03/No dirt 04/No redness. The color highlights and contours are suitable for Asian skin. Using natural light and dark structure to create three-dimensional facial contours, just like the light and dark lines revealed by the skin itself.\n3. Customize cold and warm skin tones to meet the needs of different groups of people, and beginners can easily use.','VEECCI.webp',44,5),(6,'HEXZE',689000.00,'Product Features\n1. HEXZE Cushion Made with Zeta Potential Technology: Skin-friendly, long-lasting\n2. HEXZE Oil Control Cushion creates a thin, light, moisturizing and oil-controlling foundation: Controls oil for 6-8 hours and conceals skin imperfections. 3. Double-layer elastic mesh: Covers pores and creates a smooth foundation\n4. Latex-free powder puff: Can be soaked in water to expand, soft to the touch and can be used as a makeup sponge.','HEXZE.webp',58,4),(7,'MENOW Rabbit',345000.00,'Product Features\n1. Absorbs and controls excess oil Superior oil-control powder, giving the skin a dry and smooth texture like baby skin thanks to peony essence and jojoba oil extract. Can be used instead of oil blotting paper.\n2. Maintains radiant skin even when the skin sweats Besides the ability to effectively control excess oil, natural extract powder also helps to correct the foundation and limit the loss of color tone even when sweating.\n3. Creates natural coverage Colorless or light-colored powder, creates natural coverage, creates a smooth foundation while allowing the skin to breathe and feel comfortable.','MENOW Rabbit.webp',607,4),(8,'ZEESEA',973000.00,'PRODUCT DESCRIPTION:\n- Purple primer: Creates a smooth base, helps makeup last longer and look better on the skin. Protects the skin if you often wear heavy makeup or have sensitive skin. Covers pores and scars. Controls oil, limits oily skin. Improves skin tone, helps even out skin tone. Suitable for people with dark, uneven skin. You can choose Zeesea primer 30g tube or 30g bottle.\n- Blue Zeesea primer: Creates a smooth base, helps makeup last longer and look better on the skin. Protects the skin if you often wear heavy makeup or have sensitive skin. Covers pores and scars. Controls oil, limits oily skin. Corrects skin tone, balances red tones in acne or rash areas. Suitable for people with acne or rash skin.','ZEESEA.webp',120,4),(9,'Invisible Resist L’Oréal Paris',639000.00,'PRODUCT DESCRIPTION:\nTested and proven effective on Asian skin, durable in all conditions\n2 HOURS LASTING IN HOT AND HUMID SAUNA CONDITIONS (35-40 DEGREES C)\n80 MINUTES LASTING IN WATER, HEAVY SWEATING\nNon-greasy, Non-sticky, Non-pore clogging, Suitable for all skin types','Invisible Resist L’Oréal Paris.webp',88,3),(10,'Merzy The Glam Mellow Tint',499000.00,'PRODUCT INFORMATION\n- The lipstick case is designed to be minimalist but sparkling with gray tones combined with white, inspired by the Glam style - luxurious and classy, ​​combined with a sparkling, seductive effect.\n- The lipstick is as smooth as velvet, the new generation is improved with a smooth lipstick texture, lasting for 8 hours without drying the lips.\n- The smooth matte lipstick creates a beautiful matte effect, the light texture like clouds blurs the lip lines for smooth lips\n- The lipstick color is bold and clear, fresh all day long\n- The lipstick color palette is diverse and fashionable with tones dedicated to many special occasions.','Merzy The Glam Mellow Tint.webp',40,2),(11,'Sweet mint',431000.00,'PRODUCT FEATURES:\n- SWEET MINT EYELINER DOES NOT COME WITH BRUSH, CUSTOMERS CAN BUY AN ADDITIONAL EYELINER BRUSH FOR EASY USE.\n- Gel eyeliner is easy to use, waterproof, and helps the eyeliner stay in place all day long.\n- Sweet Mint eyeliner creates a natural eyeliner line, so it is very suitable for everyday makeup style.\n- Compact design, convenient and easy to carry','Sweet mint.webp',77,5),(12,'Bobeini',102000.00,'PRODUCT FEATURES\nThe brush tip is very fine, color in just one stroke, Rich color, smooth\nWaterproof, sweatproof, all day long\nHow to use: Gently line the upper eyeliner along the base of the lashes from the beginning to the end of the eye','Bobeini.webp',44,5),(13,'FOCALLURE 5 color',669000.00,'Five-color concealer, lightweight, high coverage, easy to blend and provides full coverage\n- Non-sticky and keeps your makeup fresh all day\n- Lasts 8 hours and contains waterproof formula\n- Yellow-Brightens skin, Pink-Conceals dark circles, Brown-Conceals acne and blemishes, Green-Conceals redness, Orange-Blurs unevenness\n- Natural concealer, adheres to skin and holds makeup\n- One sheet with multiple effects can cover the entire face','FOCALLURE 5 color.webp',72,4),(14,'Cocoon',222000.00,'Advantages of Cocoon Winter Melon Sunscreen:\n- Product does not contain Oxybenzone & Octinoxate\n- Coral reef friendly\n- Does not sting eyes, water resistant\n- For oily, acne-prone, sensitive skin\n- Creates a beautiful finish, does not enhance skin tone\n- Easy to spread on the skin, does not clump, does not create unsightly white lines.\n- Does not become shiny after 8 hours of use.\n- Alcohol free\n- Sulfate free\n- Mineral oil free\n- Paraben free','Cocoon.webp',220,3),(15,'HUAQING',499000.00,'Brand: MAFFICK\nConcealer: face\nFunction: Concealer, Corrector, Even skin tone\nColor: natural color\nSpecification: 05g\nShelf life: 3 years\nSuitable for skin: common\nColor classification: Three-color concealer','HUAQING.webp',40,4),(16,'Ponds Bright',223000.00,'Product information:\n- Day cream with SPF30 supports sun protection, protects skin from dirt and UV rays. Day cream has a light tone-up effect, night cream is moist and colorless.\n- Texture: thin velvet cream.\n- Packaging: luxurious 45gr glass jar.','Ponds Bright.webp',40,3),(17,'KIMUSE',899000.00,'1. Very light texture - so you dont have to worry about accidentally applying too much. Very thin and can be built up and the color lasts for a long time.\n2. Perfect color that looks natural - the blush easily glides on the skin for a long-lasting glow, suitable for blending textures: cream blush for high color pigment, or primer for a diffused effect for a luminous effect.\n3. Lightweight and silky liquid - creates a natural-looking makeup, like a second skin, a veil of color that covers the skin for a healthy glow.','KIMUSE.webp',88,1),(18,'ZENTOP',999000.00,'Instructions for use: ZENTOP makeup set for beginners\n- Remove makeup thoroughly after use\n- Store makeup in a cool, dry place, away from sunlight','ZENTOP.webp',40,7),(19,'B.B - LUXE',769000.00,'PRODUCT DESCRIPTION:\n- Suitable for all skin types, including acne-prone skin, oily skin, dark skin.\n- Since its establishment, Lameila BB Cream Moisturing makeup foundation has always been popular with pregnant women because it brings high efficiency and cost savings when it is used as foundation, foundation, sunscreen, moisturizer and concealer.\n- Lameila BB Cream Moisturing makeup foundation gives you a natural, thin, smooth cover and reduces skin factors such as brown spots, redness.\n- The item both nourishes the skin, controls oily shine, and has high anti-glare properties, extremely waterproof. Speaks of a super smooth foundation, reducing the highest makeup stage.','B.B - LUXE.webp',40,4),(20,'Reihaku Hatomugi',519000.00,'PRODUCT USES\n- Coix seed ingredient, an excellent moisturizing ingredient that helps smooth the skin, prevents dry, rough skin\n- Restores and soothes sunburned skin, damaged by exposure to sunlight\n- Soothes the skin, reduces swelling caused by acne, allergies\n- Helps even skin tone, reduces dark spots, nourishes the skin to be white, smooth, healthy\n- Supports skin nourishment, increases skin elasticity and slows down the aging process, wrinkles on the skin\n- The product can be used as a makeup primer, helping the makeup last longer\n- The light texture helps it penetrate the skin easily','Reihaku Hatomugi.webp',40,6),(21,'OLAY TOTAL EFFECTS',483000.00,'OLAY Total Effects is the first mass-market skincare brand to introduce a powerful anti-aging ingredient, Niacinamide (Vitamin B3), proven to strengthen the skin barrier and help restore the appearance of younger-looking skin.\nOLAY Total Effects is enhanced with 50% Vitamin E, combined with a complex of vitamins C and B5 and is oil-free, helping to visibly repair and slow down the 7 signs of aging.','OLAY TOTAL EFFECTS.webp',40,6),(22,'Set SACE LADY',500000.00,'- Description:\nSACE LADY Waterproof Face Makeup Set, Natural Foundation Set\n- Included:\n1.Foundation: revolutionary formula that provides much better coverage while still giving a fresh and radiant look.\n2.Pressed Powder: Lightweight formula absorbs excess oil, while brightening features and reducing imperfections. (shade: 01 Light Natural)','Set SACE LADY.webp',90,7),(23,'Obagi 360',300000.00,'Obagi 360 Retinol 0.5 anti-aging cream with a superior formula containing 0.5% pure Retinol is applied with \"Entrapped Retinol\" transport technology to optimize the effectiveness of Retinol on the skin as well as support the skin to respond to this active ingredient.\nThe Obagi Retinol 0.5 formula also combines with moisturizing, restorative, and antioxidant active ingredients such as chamomile extract, Hyaluronic Acid, Vitamin E, Bisabolol, Vitamin C, Rum essential oil extract,... to help minimize unwanted irritation, bringing the most soothing experience to the skin using Retinol 0.5','Obagi 360.webp',40,3),(24,'FOCALLURE 140g',400000.00,'Liquid:\nOil-free concealer - covers blemishes and pores\nBrightens skin tone - protects radiant skin\nMoisturizing - highly moisturizing, rich in moisturizing factors\nBright and smooth skin - smooth texture, transparent effect','FOCALLURE 140g.webp',80,7),(25,'The Saem Cover',350000.00,'Brand: The Saem\nMade in: Korea\nThe Saem Cover Perfection Tip Concealer SPF28/PA++ is a concealer with high coverage that effectively covers freckles, acne scars or red acne spots on the skin, corrects skin tone to give you a flawless foundation.\n- Does not cause cakey skin, high sebum control ability\n- Effectively covers dark spots under the eyes to make eyes brighter.\n- Sun and UV protection up to SPF28/PA++','The Saem Cover.webp',50,3),(26,'ODBO 2019',240000.00,'OUTSTANDING ADVANTAGES\n- ODBO powder design is very eye-catching and extremely stylish, making it easy to use, polite and creating a sense of attraction.\n- Powder quality: ODBO powder has the ability to keep color for 24 hours with a smooth, natural foundation. The product helps girls faces become more harmonious and impressive, awakening the eyes of the opposite person. The powder is soft and smooth, high adhesion. Suitable for all ages and all purposes, 4 in 1: blush, eyeshadow, highlight and contour. ODBO has a micronized formula that boasts a super soft powder with extremely high adhesion for absolute coverage. Therefore, when the powder is applied to the skin, it will create a natural, smooth skin without clumping or roughness.','ODBO 2019.webp',40,5),(27,'The Watery Dew',400000.00,'- Merzy launches The Watery Dew Tint season 4 lip gloss with a soft \"jelly lipstick\" texture, easy to apply on the lips, a transparent glossy tint layer that brings natural beauty and freshness to the lips.\n- The jelly lipstick is glossy and long-lasting, along with the jelly tint that helps cover lip wrinkles, giving the feeling of soft, smooth lips\n- With a diverse color palette of easy-to-use, gentle and clear tones suitable for Asian skin tones.\n- The packaging design has a dominant blue tone along with the lid with the exclusive M monogram logo of Merzy\n- With the ability to keep the color long-lasting, the fresh color helps plump the lips with an effective lip groove covering effect','The Watery Dew.webp',60,2),(28,'Creamide Betaglucan',799000.00,'A delicate gift with natural and benign cosmetics, safely and gently cherishing beauty. Luxurious and neat gift box, with a loving message card - on your behalf to cherish and express gratitude to special women.','Creamide Betaglucan.webp',20,6),(29,'Diamond Luxury',986000.00,'Uses:\n- Night cream.\n- Helps brighten skin\n- Helps reduce skin aging, fade dark spots and brown spots.\n- Helps reduce wrinkles on the skin.\n- Helps skin become softer and more even-toned.','Diamond Luxury.webp',80,6),(30,'Set Xixi',199000.00,'Product features:\n- Easy to use, beautiful makeup\n- The product has a beautiful appearance, compact form, easy to carry.','Set Xixi.webp',33,7),(31,'Combo GSLAY YOSO',699000.00,'- \"Mirror\" lip effect\n- Thin, light lipstick, \"say no\" to stickiness- Color palette \"accepts\" all skin tones\n- 100% vegan ingredients\n- OPUNTIA Oléoactif: Antioxidant and anti-UV rays\n- Olive Squalane: Moisturizes up to 10 hours','Combo GSLAY YOSO.webp',20,7),(33,'Romand Blur Fudge',340000.00,'Glasting Water Tint (glossy tint):\n10 CHIJA BEIGE (nude orange tea)\n11 PUMPKIN BROWN (orange brown pumpkin)\n12 OMIJA RED (omija red)\n13 BERRY VIOLET (berry purple pink)','Romand Blur Fudge.webp',100,2),(34,'Lameila Mascara',199000.00,'The Super Thin Mascara with Pink Shell stands out with its advantages and uses:\n- gives you thick and naturally curled eyelashes.\n- dries extremely quickly to avoid smudging on the eyes.\n- Compact and slim design makes it convenient for you to carry everywhere.\n- Keeps eyelashes curled for a long time','Lameila Mascara.webp',20,7),(35,'The Watery Dew',400000.00,'- Merzy launches The Watery Dew Tint season 4 lip gloss with a soft \"jelly lipstick\" texture, easy to apply on the lips, a transparent glossy tint layer that brings natural beauty and freshness to the lips.\n- The jelly lipstick is glossy and long-lasting, along with the jelly tint that helps cover lip wrinkles, giving the feeling of soft, smooth lips\n- With a diverse color palette of easy-to-use, gentle and clear tones suitable for Asian skin tones.\n- The packaging design has a dominant blue tone along with the lid with the exclusive M monogram logo of Merzy\n- With the ability to keep the color long-lasting, the fresh color helps plump the lips with an effective lip groove covering effect','The Watery Dew.webp',60,2),(36,'FOCALLURE 140g',410000.00,'Oil-free concealer - covers blemishes and pores\nBrightens skin tone - protects radiant skin\nMoisturizing - highly moisturizing, rich in moisturizing factors\nBright and smooth skin - smooth texture, transparent effect','FOCALLURE 140g.webp',32,7),(41,'test1',2333.00,'check check',NULL,33,NULL);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userID` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `fullName` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` text,
  `role` enum('customer','admin') DEFAULT 'customer',
  PRIMARY KEY (`userID`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2a$12$8sBaRINgIyRTlIZL9sTr5us1yiYPHSMlAUba9yNHJUgmhApxUEMdS','Admin User','admin@gmail.com','0123456789','Ha Noi','admin'),(2,'customer','$2a$12$VChTg2OPHr.nRplnFzK2ROcKPgLpO1HB5C3Y4FqCG8EeGjjAsjyjK','Jane Smith','jane@gmail.com','0912345678','Ha Noi','customer');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-04  9:41:52
