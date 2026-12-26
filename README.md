# Nën një çadër

1. Viktima e tregon me fjalët e veta dhe AI e plotëson raportin.
2. Ajo e kontrollon, jep email-in dhe pëlqimin.
3. Merr një link konfirmimi. Kur e konfirmon, serveri e dërgon vetë.
4. Përgjigjja i shkon asaj drejtpërdrejt. Kopja në server fshihet.

Me email dërgohet te: iSIGURT.al, AKSK, Krimi Kibernetik i Policisë, Komisioneri për të Dhënat Personale dhe Telegram.
Për shqiptarët jashtë: Policia e Kosovës dhe Policia e Maqedonisë së Veriut. Italia dhe vendet e tjera hapen si formular.
AI e përkthen përshkrimin në anglisht për Telegram, në maqedonisht për policinë e Maqedonisë së Veriut dhe në italisht
për formularët e Italisë. Origjinali shqip shkon gjithmonë bashkë me të. Pa AI dërgohet vetëm origjinali.
Viktima zgjedh te cilët. Adresat ndryshohen te `.env` me TO_ISIGURT, TO_AKSK, TO_POLICIA, TO_IDP, TO_POLICIA_KS, TO_POLICIA_MK, TO_TELEGRAM.

Instagram, Facebook, TikTok, Google, StopNCII dhe Take It Down pranojnë vetëm formularin e tyre: një klikim kopjon tekstin
dhe hap formularin. Nuk plotësohen nga serveri, sepse kërkojnë hyrje, CAPTCHA ose vetë foton në pajisjen e viktimës.

## Provë në kompjuterin tënd (pa API, pa llogari)
Duhet vetëm Docker:

    ./prova.sh

Hap http://localhost:8080. Email-et e provës shfaqen te http://localhost:8025 dhe nuk dalin askund.
Ndalet me `./prova.sh ndalo`.

## Pa asnjë çelës
Pa BREVO_KEY dhe pa SMTP_HOST, raporti hapet gati në email-in e vetë viktimës dhe ajo e dërgon. Serveri nuk merr asgjë.
Kështu funksionon faqja derisa të shtohen çelësat.

## Krejt falas, pa server dhe pa PC
Tri llogari falas: Groq (AI dhe zëri), Brevo (email-et), Render (faqja).

1. Groq: krijo një çelës te console.groq.com dhe aktivizo Zero Data Retention.
2. Brevo: verifiko adresën e dërguesit dhe krijo një çelës API (jo SMTP).
3. Vendose këtë dosje në një depo private në GitHub. Skedari `.env` nuk duhet të jetë aty.
4. Render: New, Blueprint, zgjidh depon. Plotëso BASE_URL (adresa https që të jep Render), TEST_TO, MAIL_FROM,
   BREVO_KEY dhe AI_KEY. Çelësi i Groq vlen edhe për mikrofonin.

Kufijtë: Render e fik faqen kur nuk përdoret, prandaj hapja e parë vonon dhe konfirmimi duhet bërë brenda 10 minutash.
Brevo lejon 300 email-e në ditë; një raport te 5 vende harxhon 6. Një domen i yti ndihmon që email-et të mos bien në spam.

## Me serverin tënd të vogël dhe AI falas
Mjafton një server i vogël pa kartë grafike dhe një çelës falas nga console.groq.com:

    cp .env.falas.example .env      # vendos çelësin te AI_KEY dhe STT_KEY, plotëso domenin dhe email-in
    docker compose up -d --build app caddy

Te Groq hap Data Controls dhe aktivizo Zero Data Retention. Mos e vendos kurrë çelësin në faqe ose në GitHub.
Kur mbaron kufiri ditor falas, formulari vazhdon të punojë me dorë.

## Nisja për publikun, me AI në serverin tuaj
Duhen Docker, një domen që tregon te serveri, portat 80 dhe 443 të hapura dhe një llogari email me SMTP.

    cp .env.example .env      # plotësoje
    docker compose up -d --build
    docker compose exec ollama ollama pull gemma3:12b

Për kompjuter më të dobët përdor `gemma3:4b` këtu dhe te `AI_MODEL`.

## Mikrofoni
Para nisjes shkarko një model zëri si `models/zeri.bin`:

    mkdir -p models
    curl -L -o models/zeri.bin https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3-turbo-q5_0.bin

Ky është modeli i përgjithshëm i OpenAI Whisper (licencë MIT). Ka edhe një version të trajnuar për shqipen me
rreth gjysmën e gabimeve (huggingface.co/antonbanderi/fjale), por pa licencë të qartë: pyet autorin para përdorimit publik.
Mikrofoni në shfletues punon vetëm me https (ose në localhost).
Ndrysho `.env` për të përdorur OpenAI në vend të tij.

## Para LIVE=1
- Njoftoni të gjitha institucionet, merrni miratimin e tyre dhe konfirmoni adresën ku i duan raportet.
- Provoni AI me të paktën 20 histori të shpikura në shqip, edhe me gabime dhe pa "ë".
- Vendosni SPF, DKIM dhe DMARC te domeni, që email-et të mos bien në spam.
- Flisni me një jurist për ligjin e të dhënave personale dhe shkruani një njoftim privatësie.
- Mos shtoni ngarkim fotosh ose videosh.

## Mirë të dihet
- Raportet e pakonfirmuara humbasin kur rindizet serveri. Është me qëllim: nuk shkruhen në disk.
- Ofruesi i email-it mund të ruajë kopje te "Sent". Çaktivizojeni ose fshijini rregullisht.
- Pa AI (`AI_URL` bosh) formulari plotësohet me dorë.
