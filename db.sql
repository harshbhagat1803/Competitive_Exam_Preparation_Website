CREATE DATABASE  IF NOT EXISTS `competitive_exam_portal` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `competitive_exam_portal`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: competitive_exam_portal
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `exam_questions`
--

DROP TABLE IF EXISTS `exam_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `exam` varchar(20) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `question` text NOT NULL,
  `option_a` varchar(255) NOT NULL,
  `option_b` varchar(255) NOT NULL,
  `option_c` varchar(255) NOT NULL,
  `option_d` varchar(255) NOT NULL,
  `answer` char(1) NOT NULL,
  `uploaded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=160 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_questions`
--

LOCK TABLES `exam_questions` WRITE;
/*!40000 ALTER TABLE `exam_questions` DISABLE KEYS */;
INSERT INTO `exam_questions` VALUES (1,'JEE','Physics','What is the unit of electric current?','Volt','Ampere','Ohm','Coulomb','B','2026-03-25 08:05:19'),(2,'JEE','Physics','A body of mass 2 kg is moving with velocity 3 m/s. What is its kinetic energy?','3 J','6 J','9 J','18 J','C','2026-03-25 08:05:19'),(3,'JEE','Physics','Which of the following is a scalar quantity?','Force','Velocity','Energy','Acceleration','C','2026-03-25 08:05:19'),(4,'JEE','Physics','The acceleration due to gravity on Earth is approximately?','9.8 m/s²','10 m/s²','9 m/s²','8 m/s²','A','2026-03-25 08:05:19'),(5,'JEE','Physics','Coulomb’s law deals with?','Electric force','Magnetic force','Gravitational force','Nuclear force','A','2026-03-25 08:05:19'),(6,'JEE','Physics','Which law states that magnetic flux through a coil induces EMF?','Faraday’s law','Lenz’s law','Ohm’s law','Kirchhoff’s law','A','2026-03-25 08:05:19'),(7,'JEE','Physics','The speed of light in vacuum is approximately?','3 × 10⁶ m/s','3 × 10⁸ m/s','3 × 10¹⁰ m/s','3 × 10⁴ m/s','B','2026-03-25 08:05:19'),(8,'JEE','Physics','Unit of work is?','Joule','Watt','Newton','Pascal','A','2026-03-25 08:05:19'),(9,'JEE','Physics','Pressure at a depth h in liquid of density ρ is?','ρgh','ρg/h','gh/ρ','ρ+h*g','A','2026-03-25 08:05:19'),(10,'JEE','Physics','The frequency of a wave is 50 Hz. Its period is?','0.02 s','0.05 s','0.1 s','0.5 s','C','2026-03-25 08:05:19'),(11,'JEE','Physics','An object is in equilibrium when?','Net force is zero','Net torque is zero','Both net force and net torque are zero','Only weight acts on it','C','2026-03-25 08:05:19'),(12,'JEE','Physics','SI unit of power is?','Watt','Joule','Newton','Pascal','A','2026-03-25 08:05:19'),(13,'JEE','Physics','Which of the following is an example of projectile motion?','Stone thrown horizontally','Car on road','Ball rolling on floor','Satellite orbiting Earth','A','2026-03-25 08:05:19'),(14,'JEE','Physics','The law of conservation of energy was formulated by?','Newton','Einstein','Joule','Lavoisier','C','2026-03-25 08:05:19'),(15,'JEE','Physics','Which of the following is a vector quantity?','Speed','Distance','Displacement','Time','C','2026-03-25 08:05:19'),(16,'JEE','Physics','Acceleration of a body in free fall near Earth is?','0 m/s²','9.8 m/s²','10 m/s²','Depends on mass','B','2026-03-25 08:05:19'),(17,'JEE','Physics','Ohm’s law states that?','V ∝ I','V ∝ I²','V ∝ 1/I','V ∝ √I','A','2026-03-25 08:05:19'),(18,'JEE','Physics','The unit of electric charge is?','Volt','Coulomb','Ampere','Ohm','B','2026-03-25 08:05:19'),(19,'JEE','Physics','Which of the following is a fundamental force?','Friction','Tension','Gravitational force','Centrifugal force','C','2026-03-25 08:05:19'),(20,'JEE','Physics','Refractive index of a medium is defined as?','Speed of light in medium / Speed in vacuum','Speed in vacuum / Speed in medium','Wavelength in medium / Wavelength in vacuum','None','B','2026-03-25 08:05:19'),(21,'JEE','Chemistry','Which is the most electronegative element?','Oxygen','Fluorine','Chlorine','Nitrogen','B','2026-03-25 08:05:19'),(22,'JEE','Chemistry','Molecular formula of ozone is?','O2','O3','O4','O','B','2026-03-25 08:05:19'),(23,'JEE','Chemistry','pH of pure water at 25°C is?','6','7','8','7.4','B','2026-03-25 08:05:19'),(24,'JEE','Chemistry','The atomic number of carbon is?','6','12','14','8','A','2026-03-25 08:05:19'),(25,'JEE','Chemistry','The gas evolved when zinc reacts with hydrochloric acid is?','Oxygen','Hydrogen','Chlorine','Carbon dioxide','B','2026-03-25 08:05:19'),(26,'JEE','Chemistry','Which of the following is a noble gas?','Neon','Oxygen','Nitrogen','Chlorine','A','2026-03-25 08:05:19'),(27,'JEE','Chemistry','Avogadro’s number is?','6.022 × 10²³','3.14 × 10²³','9.8 × 10²³','1 × 10²³','A','2026-03-25 08:05:19'),(28,'JEE','Chemistry','Which acid is present in vinegar?','Sulfuric acid','Acetic acid','Hydrochloric acid','Nitric acid','B','2026-03-25 08:05:19'),(29,'JEE','Chemistry','Which of the following is an alkali metal?','Sodium','Calcium','Aluminium','Iron','A','2026-03-25 08:05:19'),(30,'JEE','Chemistry','Which element has the highest first ionization energy?','Lithium','Fluorine','Oxygen','Neon','D','2026-03-25 08:05:19'),(31,'JEE','Chemistry','Chemical formula of washing soda is?','Na2CO3·10H2O','NaHCO3','NaCl','NaOH','A','2026-03-25 08:05:19'),(32,'JEE','Chemistry','Which is the main component of natural gas?','Methane','Ethane','Propane','Butane','A','2026-03-25 08:05:19'),(33,'JEE','Chemistry','Which of the following is a transition metal?','Calcium','Titanium','Sodium','Potassium','B','2026-03-25 08:05:19'),(34,'JEE','Chemistry','Boiling point of water at 1 atm is?','90°C','95°C','100°C','105°C','C','2026-03-25 08:05:19'),(35,'JEE','Chemistry','Oxidation state of Cr in Cr2O3 is?','+3','+2','+6','+1','A','2026-03-25 08:05:19'),(36,'JEE','Chemistry','Which is an example of an ester?','CH3COOH','CH3COOCH3','CH4','C2H5OH','B','2026-03-25 08:05:19'),(37,'JEE','Chemistry','Which gas is known as laughing gas?','Nitrogen','Nitrous oxide','Carbon dioxide','Oxygen','B','2026-03-25 08:05:19'),(38,'JEE','Chemistry','Which type of bond is present in NaCl?','Covalent','Ionic','Metallic','Hydrogen','B','2026-03-25 08:05:19'),(39,'JEE','Chemistry','Molecular formula of glucose is?','C6H12O6','C12H22O11','C2H5OH','CH3COOH','A','2026-03-25 08:05:19'),(40,'JEE','Chemistry','Which of the following is a strong acid?','HCl','CH3COOH','H2CO3','HF','A','2026-03-25 08:05:19'),(41,'JEE','Maths','Derivative of sin(x) is?','cos(x)','-cos(x)','sin(x)','-sin(x)','A','2026-03-25 08:05:19'),(42,'JEE','Maths','Integral of 1/x dx is?','ln(x)','1/x','x','e^x','A','2026-03-25 08:05:19'),(43,'JEE','Maths','Value of lim x→0 (sin x)/x?','0','1','Undefined','∞','B','2026-03-25 08:05:19'),(44,'JEE','Maths','The roots of x² - 5x + 6 = 0 are?','1 and 6','2 and 3','-2 and -3','3 and 4','B','2026-03-25 08:05:19'),(45,'JEE','Maths','Sum of first 100 natural numbers is?','5050','5000','4950','5100','A','2026-03-25 08:05:19'),(46,'JEE','Maths','Derivative of x² is?','2x','x','x²','2','A','2026-03-25 08:05:19'),(47,'JEE','Maths','Value of cos(0°)?','0','1','-1','Undefined','B','2026-03-25 08:05:19'),(48,'JEE','Maths','Area of a circle with radius r is?','πr²','2πr','πr','πr³','A','2026-03-25 08:05:19'),(49,'JEE','Maths','If f(x) = x³, then f’’(x) = ?','3x²','6x','x²','6x²','B','2026-03-25 08:05:19'),(50,'JEE','Maths','Equation of a straight line with slope m and y-intercept c is?','y = mx + c','y = x/m + c','y = m + cx','y = c - mx','A','2026-03-25 08:05:19'),(51,'JEE','Maths','The sum of angles in a triangle is?','180°','90°','360°','270°','A','2026-03-25 08:05:19'),(52,'JEE','Maths','If sin²θ + cos²θ = ?','0','1','2','-1','B','2026-03-25 08:05:19'),(53,'JEE','Maths','Limit of (1 + 1/n)^n as n→∞ is?','e','1','0','∞','A','2026-03-25 08:05:19'),(54,'JEE','Maths','The derivative of e^x is?','x e^x','e^x','e','x','B','2026-03-25 08:05:19'),(55,'JEE','Maths','The determinant of [[1,2],[3,4]] is?','-2','2','1','-1','A','2026-03-25 08:05:19'),(56,'JEE','Maths','The roots of x² + x + 1 = 0 are?','-1 and 1','Complex','0 and 1','1 and -2','B','2026-03-25 08:05:19'),(57,'JEE','Maths','The sum of an arithmetic series with first term a, last term l, and n terms?','n(a+l)/2','n(a-l)/2','(a+l)/n','2n(a+l)','A','2026-03-25 08:05:19'),(58,'JEE','Maths','Value of tan 45°?','0','1','√3','-1','B','2026-03-25 08:05:19'),(59,'JEE','Maths','Integral of cos(x) dx?','sin(x) + C','-sin(x) + C','cos(x) + C','-cos(x) + C','A','2026-03-25 08:05:19'),(60,'JEE','Maths','The standard deviation of a data set measures?','Central tendency','Dispersion','Sum','Mean','B','2026-03-25 08:05:19'),(61,'MHCET','Chemistry','In acidic solution, MnO4⁻ is reduced to Mn²⁺. The oxidizing agent is?','MnO4⁻','Mn²⁺','H₂O','H⁺','A','2026-03-25 08:05:19'),(62,'MHCET','Chemistry','Which of the following has the highest lattice energy?','NaCl','MgO','KCl','CaF₂','B','2026-03-25 08:05:19'),(63,'MHCET','Chemistry','The correct IUPAC name of CH₃CH₂COCl is?','Propanoyl chloride','Propyl chloride','Chloropropane','Ethyl chloride','A','2026-03-25 08:05:19'),(64,'MHCET','Chemistry','pH of a 0.01 M HCl solution is?','1','2','3','4','B','2026-03-25 08:05:19'),(65,'MHCET','Chemistry','Which of the following is a transition metal ion with colour?','Sc³⁺','Ti⁴⁺','Cu²⁺','Zn²⁺','C','2026-03-25 08:05:19'),(66,'MHCET','Chemistry','The van’t Hoff factor for CaCl₂ in solution is?','1','2','3','4','C','2026-03-25 08:05:19'),(67,'MHCET','Chemistry','In an electrochemical cell, oxidation occurs at?','Anode','Cathode','Both','Neither','A','2026-03-25 08:05:19'),(68,'MHCET','Chemistry','Rate law for a reaction 2A → products is found to be rate = k[A]². The order is?','0','1','2','3','C','2026-03-25 08:05:19'),(69,'MHCET','Chemistry','Which of the following is most basic?','NH₃','Pyrrole','Pyridine','Benzene','C','2026-03-25 08:05:19'),(70,'MHCET','Chemistry','Which compound shows optical isomerism?','2‑butanone','2‑chloroethanol','Tartaric acid','Acetaldehyde','C','2026-03-25 08:05:19'),(71,'MHCET','Chemistry','Standard electrode potential of Zn²⁺/Zn is –0.76 V. A cell with Cu²⁺/Cu and Zn²⁺/Zn will produce?','Voltage > 0','Voltage = 0','Voltage < 0','Cannot say','A','2026-03-25 08:05:19'),(72,'MHCET','Chemistry','Which of the following solutions will have highest boiling point?','0.1 M glucose','0.1 M NaCl','0.1 M CaCl₂','0.1 M AlCl₃','D','2026-03-25 08:05:19'),(73,'MHCET','Chemistry','Which reagent converts alcohol to alkyl halide?','PCC','SOCl₂','NaBH₄','KMnO₄','B','2026-03-25 08:05:19'),(74,'MHCET','Chemistry','Tollen’s reagent test identifies?','Ketones','Aldehydes','Esters','Alcohols','B','2026-03-25 08:05:19'),(75,'MHCET','Chemistry','Which gas is evolved when Zn reacts with HCl?','O₂','H₂','Cl₂','CO₂','B','2026-03-25 08:05:19'),(76,'MHCET','Chemistry','The major product of nitration of benzene is?','Nitrobenzene','Aniline','Phenol','Benzaldehyde','A','2026-03-25 08:05:19'),(77,'MHCET','Chemistry','Hybridization of carbon in CO₂ is?','sp','sp²','sp³','d²sp³','A','2026-03-25 08:05:19'),(78,'MHCET','Chemistry','Which has the highest boiling point among isomers of pentane?','n‑pentane','isopentane','neopentane','All same','A','2026-03-25 08:05:19'),(79,'MHCET','Chemistry','In equilibrium H₂ + I₂ ⇌ 2HI, if initially only H₂ and I₂ are present, increasing temperature shifts equilibrium?','To left','To right','No change','Depends on pressure','A','2026-03-25 08:05:19'),(80,'MHCET','Biology','The functional unit of the kidney is?','Nephron','Neuron','Alveoli','Lobule','A','2026-03-25 08:05:19'),(81,'MHCET','Biology','Which vitamin is essential for blood clotting?','Vitamin A','Vitamin D','Vitamin K','Vitamin C','C','2026-03-25 08:05:19'),(82,'MHCET','Biology','Where does the Krebs cycle occur?','Cytoplasm','Mitochondrial matrix','Chloroplast','Golgi body','B','2026-03-25 08:05:19'),(83,'MHCET','Biology','DNA replication is?','Conservative','Semi‑conservative','Dispersive','None','B','2026-03-25 08:05:19'),(84,'MHCET','Biology','Which hormone regulates blood sugar level?','Insulin','Adrenaline','Thyroxine','ACTH','A','2026-03-25 08:05:19'),(85,'MHCET','Biology','The site of fertilization in humans is?','Ovary','Uterus','Fallopian tube','Vagina','C','2026-03-25 08:05:19'),(86,'MHCET','Biology','Xylem transports?','Food','Water & minerals','Hormones','Proteins','B','2026-03-25 08:05:19'),(87,'MHCET','Biology','Which ecosystem has highest productivity?','Desert','Tropical rain forest','Tundra','Grassland','B','2026-03-25 08:05:19'),(88,'MHCET','Biology','Primary growth in plants is due to?','Lateral meristem','Apical meristem','Intercalary meristem','Cambium','B','2026-03-25 08:05:19'),(89,'MHCET','Biology','Osmosis is movement of water from?','Low to high solute concentration','High to low solute concentration','No movement','Water to solute','A','2026-03-25 08:05:19'),(90,'MHCET','Biology','Which biome is characterised by permafrost?','Tropical forest','Tundra','Grassland','Desert','B','2026-03-25 08:05:19'),(91,'MHCET','Biology','Antibodies are produced by?','Red blood cells','Platelets','B‑lymphocytes','T‑lymphocytes','C','2026-03-25 08:05:19'),(92,'MHCET','Biology','Which organelle is site of ATP synthesis?','Ribosome','Chloroplast','Mitochondria','Nucleus','C','2026-03-25 08:05:19'),(93,'MHCET','Biology','Genetic material in most viruses is?','DNA only','RNA only','Both DNA & RNA','Protein only','B','2026-03-25 08:05:19'),(94,'MHCET','Biology','Which process releases maximum energy?','Aerobic respiration','Anaerobic respiration','Fermentation','Photosynthesis','A','2026-03-25 08:05:19'),(95,'MHCET','Biology','Which hormone initiates “fight or flight” response?','Insulin','Glucagon','Adrenaline','Thyroxine','C','2026-03-25 08:05:19'),(96,'MHCET','Biology','Stomata help in?','Photosynthesis','Transpiration','Respiration','Digestion','B','2026-03-25 08:05:19'),(97,'MHCET','Biology','Blood group lacking both A and B antigens?','A','B','O','AB','C','2026-03-25 08:05:19'),(98,'MHCET','Biology','Which structure produces bile?','Pancreas','Liver','Gallbladder','Kidney','B','2026-03-25 08:05:19'),(99,'MHCET','Biology','The study of interaction of organisms with environment is called?','Anatomy','Ecology','Genetics','Physiology','B','2026-03-25 08:05:19'),(100,'MHCET','Maths','If f(x) = x² + 3x, then f’(x) = ?','2x + 3','x²','3x','x² + 3','A','2026-03-25 08:05:19'),(101,'MHCET','Maths','The value of lim x→0 (sin 2x)/x is?','0','1','2','Undefined','C','2026-03-25 08:05:19'),(102,'MHCET','Maths','Sum of first n natural numbers is?','n(n+1)/2','n²','n²+n','n(n-1)/2','A','2026-03-25 08:05:19'),(103,'MHCET','Maths','The roots of x² – 5x + 6 = 0 are?','1 and 6','2 and 3','-2 and -3','3 and 4','B','2026-03-25 08:05:19'),(104,'MHCET','Maths','The derivative of sin x is?','cos x','-cos x','sin x','-sin x','A','2026-03-25 08:05:19'),(105,'MHCET','Maths','The integral ∫ x dx is?','x²/2 + C','1/x + C','x + C','ln x + C','A','2026-03-25 08:05:19'),(106,'MHCET','Maths','Value of cos²30° + sin²60°?','0','1','1/2','3/2','B','2026-03-25 08:05:19'),(107,'MHCET','Maths','If a = 3, b = 4, c = 5, the triangle is?','Equilateral','Isosceles','Right-angled','Scalene','C','2026-03-25 08:05:19'),(108,'MHCET','Maths','The derivative of e^x is?','e^x','x e^x','1/e^x','xe^(-x)','A','2026-03-25 08:05:19'),(109,'MHCET','Maths','Area of a circle with radius r?','πr²','2πr','πr','πr³','A','2026-03-25 08:05:19'),(110,'MHCET','Maths','The roots of x² + x + 1 = 0 are?','Real','Complex','Zero','Infinite','B','2026-03-25 08:05:19'),(111,'MHCET','Maths','Equation of straight line with slope m and y-intercept c?','y = mx + c','y = m/x + c','y = m + cx','y = c – mx','A','2026-03-25 08:05:19'),(112,'MHCET','Maths','Sum of n terms of an AP with first term a and common difference d?','n/2 [2a + (n–1)d]','n(a+d)','n(a+d)/2','n²d','A','2026-03-25 08:05:19'),(113,'MHCET','Maths','Value of tan 45°?','0','1','√3','-1','B','2026-03-25 08:05:19'),(114,'MHCET','Maths','The standard deviation measures?','Central tendency','Dispersion','Sum','Mean','B','2026-03-25 08:05:19'),(115,'MHCET','Maths','Derivative of ln x?','1/x','ln x','x','x²','A','2026-03-25 08:05:19'),(116,'MHCET','Maths','Limit of (1 + 1/n)^n as n → ∞?','1','0','e','∞','C','2026-03-25 08:05:19'),(117,'MHCET','Maths','The integral of cos x dx?','sin x + C','-sin x + C','cos x + C','-cos x + C','A','2026-03-25 08:05:19'),(118,'MHCET','Maths','Equation of a circle with center (h,k) and radius r?','(x–h)² + (y–k)² = r²','x² + y² = r²','(x+h)² + (y+k)² = r²','(x–h)² – (y–k)² = r²','A','2026-03-25 08:05:19'),(119,'MHCET','Maths','If sin²θ + cos²θ = ?','0','1','2','-1','B','2026-03-25 08:05:19'),(120,'NEET','Chemistry','Which of the following is the strongest oxidizing agent?','F₂','Cl₂','O₃','H₂O₂','A','2026-03-25 08:05:19'),(121,'NEET','Chemistry','pH of 0.01 M H₂SO₄ solution is approximately?','1','2','3','4','B','2026-03-25 08:05:19'),(122,'NEET','Chemistry','Which metal reacts fastest with cold water?','K','Na','Mg','Ca','A','2026-03-25 08:05:19'),(123,'NEET','Chemistry','The product of saponification of an ester is?','Alcohol + Acid','Alcohol + Salt of acid','Acid only','Alcohol only','B','2026-03-25 08:05:19'),(124,'NEET','Chemistry','Hybridization of carbon in CH₂O is?','sp','sp²','sp³','sp³d','B','2026-03-25 08:05:19'),(125,'NEET','Chemistry','Which of the following compounds exhibits optical isomerism?','CH₃CH₂CH₂OH','CH₃CH(OH)COOH','CH₃CH₂CHO','CH₃COCH₃','B','2026-03-25 08:05:19'),(126,'NEET','Chemistry','Which of the following is amphoteric?','Al(OH)₃','NaOH','HCl','Ca(OH)₂','A','2026-03-25 08:05:19'),(127,'NEET','Chemistry','Which gas is liberated when Zn reacts with dilute H₂SO₄?','O₂','H₂','SO₂','CO₂','B','2026-03-25 08:05:19'),(128,'NEET','Chemistry','The molecular formula of glucose is?','C₆H₁₂O₆','C₁₂H₂₂O₁₁','C₂H₅OH','CH₃COOH','A','2026-03-25 08:05:19'),(129,'NEET','Chemistry','The oxidation state of Cr in CrO₄²⁻ is?','+6','+3','+2','+4','A','2026-03-25 08:05:19'),(130,'NEET','Chemistry','Which of the following is a reducing sugar?','Sucrose','Glucose','Starch','Cellulose','B','2026-03-25 08:05:19'),(131,'NEET','Chemistry','Which reaction is used to detect aldehydes?','Benedict’s test','Tollens’ test','Baeyers test','Iodoform test','B','2026-03-25 08:05:19'),(132,'NEET','Chemistry','Which of the following is a polymer?','Urea','Bakelite','Glucose','Methane','B','2026-03-25 08:05:19'),(133,'NEET','Chemistry','Electrolysis of molten NaCl produces?','Na + Cl₂','NaCl + H₂','Na + H₂','NaOH + Cl₂','A','2026-03-25 08:05:19'),(134,'NEET','Chemistry','Which is more acidic?','CH₃COOH','HCOOH','CH₄','C₂H₅OH','B','2026-03-25 08:05:19'),(135,'NEET','Chemistry','Which type of hybridization occurs in BF₃?','sp','sp²','sp³','sp³d','B','2026-03-25 08:05:19'),(136,'NEET','Chemistry','Which acid is present in vinegar?','HCl','CH₃COOH','H₂SO₄','HNO₃','B','2026-03-25 08:05:19'),(137,'NEET','Chemistry','Which compound is aromatic?','Cyclobutadiene','Benzene','Cyclooctatetraene','1,3-Butadiene','B','2026-03-25 08:05:19'),(138,'NEET','Chemistry','Ionic product of water at 25°C?','1 × 10⁻¹⁴','1 × 10⁻¹²','1 × 10⁻¹⁰','1 × 10⁻¹⁶','A','2026-03-25 08:05:19'),(139,'NEET','Chemistry','Which of the following is paramagnetic?','O₂','N₂','CO₂','H₂','A','2026-03-25 08:05:19'),(140,'NEET','Biology','Which organelle is the site of oxidative phosphorylation?','Mitochondria','Chloroplast','Ribosome','Nucleus','A','2026-03-25 08:05:19'),(141,'NEET','Biology','Which blood cells are responsible for antibody production?','T-lymphocytes','B-lymphocytes','Neutrophils','Monocytes','B','2026-03-25 08:05:19'),(142,'NEET','Biology','During transcription, the enzyme responsible for RNA synthesis is?','DNA polymerase','RNA polymerase','Ligase','Helicase','B','2026-03-25 08:05:19'),(143,'NEET','Biology','Which hormone is secreted by the adrenal medulla?','Cortisol','Adrenaline','Aldosterone','Insulin','B','2026-03-25 08:05:19'),(144,'NEET','Biology','The functional unit of the kidney is?','Nephron','Lobule','Neuron','Alveoli','A','2026-03-25 08:05:19'),(145,'NEET','Biology','Which vitamin is essential for blood clotting?','Vitamin A','Vitamin K','Vitamin D','Vitamin C','B','2026-03-25 08:05:19'),(146,'NEET','Biology','During photosynthesis, the oxygen released comes from?','CO₂','H₂O','Glucose','Chlorophyll','B','2026-03-25 08:05:19'),(147,'NEET','Biology','Which biome has permafrost?','Tundra','Desert','Grassland','Tropical rainforest','A','2026-03-25 08:05:19'),(148,'NEET','Biology','Which enzyme converts ATP to cyclic AMP?','ATPase','Cyclase','Kinase','Phosphatase','B','2026-03-25 08:05:19'),(149,'NEET','Biology','The type of RNA that carries amino acids is?','mRNA','tRNA','rRNA','snRNA','B','2026-03-25 08:05:19'),(150,'NEET','Biology','Which process reduces the chromosome number by half?','Mitosis','Meiosis','Fertilization','Binary fission','B','2026-03-25 08:05:19'),(151,'NEET','Biology','Which plant tissue is responsible for transport of water?','Xylem','Phloem','Parenchyma','Collenchyma','A','2026-03-25 08:05:19'),(152,'NEET','Biology','Which of the following is a chemosynthetic autotroph?','Green plants','Cyanobacteria','Nitrosomonas','Fungi','C','2026-03-25 08:05:19'),(153,'NEET','Biology','Which part of the brain regulates heart rate and breathing?','Cerebrum','Cerebellum','Medulla oblongata','Hypothalamus','C','2026-03-25 08:05:19'),(154,'NEET','Biology','Blood group lacking both A and B antigens is?','A','B','O','AB','C','2026-03-25 08:05:19'),(155,'NEET','Biology','Which hormone stimulates milk ejection during lactation?','Prolactin','Oxytocin','Estrogen','Progesterone','B','2026-03-25 08:05:19'),(156,'NEET','Biology','Which component of blood helps in clotting?','Platelets','RBC','WBC','Plasma','A','2026-03-25 08:05:19'),(157,'NEET','Biology','Which of the following exhibits nitrogen fixation?','Rhizobium','Yeast','E. coli','Aspergillus','A','2026-03-25 08:05:19'),(158,'NEET','Biology','Which gas is primarily responsible for global warming?','O₂','CO₂','N₂','CH₄','B','2026-03-25 08:05:19'),(159,'NEET','Biology','The study of interaction of organisms with environment is called?','Genetics','Anatomy','Physiology','Ecology','D','2026-03-25 08:05:19');
/*!40000 ALTER TABLE `exam_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `exam` varchar(50) DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lectures`
--

DROP TABLE IF EXISTS `lectures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lectures` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `youtube_link` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lectures`
--

LOCK TABLES `lectures` WRITE;
/*!40000 ALTER TABLE `lectures` DISABLE KEYS */;
INSERT INTO `lectures` VALUES (3,'Basic Physics Lecture 1','Full physics lecture covering important concepts','https://www.youtube.com/watch?v=b1t41Q3xRM8'),(4,'Basic Chemistry Lecture','Full chemistry lecture covering important concepts','https://www.youtube.com/watch?v=5iTOphGnCtg'),(5,'Basic Biology Lecture','Full biology lecture covering important concepts','https://www.youtube.com/watch?v=3tisOnOkwzo');
/*!40000 ALTER TABLE `lectures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_bank`
--

DROP TABLE IF EXISTS `question_bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_bank` (
  `id` int NOT NULL AUTO_INCREMENT,
  `exam` varchar(20) DEFAULT NULL,
  `subject` varchar(50) DEFAULT NULL,
  `pdf_file` varchar(255) DEFAULT NULL,
  `uploaded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_bank`
--

LOCK TABLES `question_bank` WRITE;
/*!40000 ALTER TABLE `question_bank` DISABLE KEYS */;
/*!40000 ALTER TABLE `question_bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recommendations`
--

DROP TABLE IF EXISTS `recommendations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recommendations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `examiner_id` int NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  KEY `examiner_id` (`examiner_id`),
  CONSTRAINT `recommendations_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`),
  CONSTRAINT `recommendations_ibfk_2` FOREIGN KEY (`examiner_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recommendations`
--

LOCK TABLES `recommendations` WRITE;
/*!40000 ALTER TABLE `recommendations` DISABLE KEYS */;
/*!40000 ALTER TABLE `recommendations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `results`
--

DROP TABLE IF EXISTS `results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `results` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `exam` varchar(20) DEFAULT NULL,
  `subject` varchar(50) DEFAULT NULL,
  `score` int DEFAULT NULL,
  `total_questions` int DEFAULT NULL,
  `taken_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `results_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `results`
--

LOCK TABLES `results` WRITE;
/*!40000 ALTER TABLE `results` DISABLE KEYS */;
/*!40000 ALTER TABLE `results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','examiner','student') NOT NULL,
  `course` enum('MHCET','JEE','NEET') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin User','admin@portal.com','admin123','admin',NULL),(2,'Examiner One','examiner1@portal.com','exam123','examiner',NULL),(4,'Pushkar','test@gmail.com','scrypt:32768:8:1$fGISSVqwWN9kTZ9g$9f3d39dc5c548282f482f5f51607e677136de57e7dfa40c9975362a029dbdf2162e095d751328e2ae4affae85ac4f2730def0388b8853ea754ab9a513fc1b6bc','student','MHCET'),(5,'Pushkar','pushkarj864@gmail.com','scrypt:32768:8:1$MRi26FSCoadBFAZS$6f4d4ef28a06d2d07b878033ee5965b3f21f49a84a7e99280b3ba6e29646290e208abc8d0f1a2c72895e6e854602eb219fd5a34a0a78ae64718e64fe48a79078','student','MHCET');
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

-- Dump completed on 2026-03-31 22:30:39
