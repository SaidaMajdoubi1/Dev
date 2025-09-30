import pandas as pd
import random
import faker
from uuid import uuid4

# Initialiser Faker avec des noms arabes en caractères latins
fake = faker.Faker('ar_SA')

# Classes et régimes disponibles
classes = ['5 A', '5 D', '3 B', '6 A', '4 A', '3 A', '4 C', '6 D']
regimes = ['PANIER REPAS', 'EXTERNE LIBRE', "DEMI-PENSIONNAIRE DANS L'ÉTABLISSEMENT"]

# Générer 200 étudiants
students = []

for _ in range(200):
    first_name = fake.first_name()
    last_name = fake.last_name()
    code = ''.join([str(random.randint(0, 9)) for _ in range(random.randint(10, 15))])
    class_name = random.choice(classes)
    regime = random.choice(regimes)
    qr_code = f"{first_name}_{last_name}_{code}"

    students.append([
        last_name, first_name, code, class_name, regime, qr_code
    ])

# Créer le DataFrame
df = pd.DataFrame(students, columns=[
    "nom", "prenom", "code", "classe", "regime", "qrCode"
])

# Sauvegarder dans un fichier CSV
df.to_csv("students_import_with_qrcode.csv", index=False)

print("✅ Fichier 'students_import_with_qrcode.csv' généré avec succès.")
