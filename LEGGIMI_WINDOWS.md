# 🗺️ Google Maps Scraper - Guida per Windows / Surface Laptop Go

## 🎯 INSTALLAZIONE FACILE - 3 PASSI

### ✅ **PASSO 1: Installa Python** (solo la prima volta)

1. Vai su: https://www.python.org/downloads/
2. Scarica **Python 3.9** o **Python 3.10** (raccomandato per Surface)
3. **IMPORTANTE**: Durante l'installazione:
   - ✅ Seleziona **"Add Python to PATH"** (casella in basso)
   - ✅ Clicca **"Install Now"**

### ✅ **PASSO 2: Scarica il programma da GitHub**

**Opzione A - Con Git** (consigliato):
```bash
git clone https://github.com/rickyvale04/GoogleMapsScraper_Ben.git
cd GoogleMapsScraper_Ben
```

**Opzione B - Download ZIP**:
1. Vai su GitHub: https://github.com/rickyvale04/GoogleMapsScraper_Ben
2. Clicca il pulsante verde **"Code"** → **"Download ZIP"**
3. Estrai lo ZIP in una cartella (es: `C:\GoogleMapsScraper_Ben`)
4. Apri la cartella estratta

### ✅ **PASSO 3: Esegui l'installazione**

1. **Doppio click** su `setup.bat`
2. Aspetta che finisca (potrebbero volerci 2-5 minuti)
3. Quando vedi "INSTALLAZIONE COMPLETATA!" sei pronto! ✅

---

## 🚀 COME USARE IL PROGRAMMA

### **Metodo 1: Interfaccia Web** (Più facile! 😊)

1. **Doppio click** su `START.bat`
2. Aspetta che si apra la finestra nera (terminale)
3. Quando vedi "Running on http://127.0.0.1:5000"
4. Apri il browser e vai su: **http://localhost:5000**
5. Usa l'interfaccia grafica! 🎨

**Nella pagina web:**
- Scrivi la tua ricerca (es: "ristoranti Milano")
- Scegli quanti risultati vuoi (1-100)
- Clicca **"Avvia Ricerca"**
- Attendi che il browser si apra automaticamente
- Scarica il file CSV con i risultati! 📊

### **Metodo 2: Linea di Comando** (Per utenti avanzati)

Apri **Prompt dei Comandi** o **PowerShell** nella cartella del programma:

```bash
# Esempio base
python main.py -s "pizzerie Roma" -t 20

# Con nome file personalizzato
python main.py -s "hotel Firenze" -t 50 -o risultati_hotel.csv

# Aggiungi risultati a un file esistente
python main.py -s "bar Napoli" -t 30 --append
```

**Parametri:**
- `-s` : La tua ricerca (es: "parrucchieri Milano")
- `-t` : Numero minimo di risultati da ottenere
- `-o` : Nome del file di output (default: result.csv)
- `--append` : Aggiungi risultati invece di sovrascrivere

---

## 📊 DATI ESTRATTI

Per ogni attività il programma estrae:

| Campo | Descrizione | Esempio |
|-------|-------------|---------|
| **name** | Nome dell'attività | "Ristorante Da Luigi" |
| **address** | Indirizzo completo | "Via Roma 123, Milano" |
| **phone_number** | Telefono | "+39 02 1234567" |
| **website** | Sito web | "www.ristorantedaluigi.it" |
| **reviews_count** | Numero recensioni | 245 |
| **reviews_average** | Media stelline | 4.5 |
| **place_type** | Tipo attività | "Ristorante italiano" |
| **opens_at** | Orari apertura | "Apre alle 12:00" |

I risultati vengono salvati in formato **CSV** (apribile con Excel).

---

## ❓ PROBLEMI COMUNI & SOLUZIONI

### ⚠️ "Python non è installato"
**Soluzione**:
1. Installa Python da https://www.python.org/downloads/
2. **RICORDA**: Seleziona "Add Python to PATH" durante l'installazione
3. Riavvia il computer dopo l'installazione
4. Esegui di nuovo `setup.bat`

### ⚠️ "Il programma si chiude subito"
**Soluzione**:
1. Esegui `setup.bat` di nuovo per verificare le dipendenze
2. Controlla che hai installato Python 3.8, 3.9 o 3.10 (non 3.11+)

### ⚠️ "Il browser non si apre"
**Soluzione**:
1. Apri il terminale nella cartella del programma
2. Esegui: `python -m playwright install chromium`
3. Riprova a eseguire il programma

### ⚠️ "Errore: ModuleNotFoundError"
**Soluzione**:
1. Esegui di nuovo `setup.bat`
2. O manualmente: `python -m pip install -r requirements.txt`

### ⚠️ "Il server è già in esecuzione"
**Soluzione**:
1. Chiudi la finestra nera (terminale) precedente
2. O premi `CTRL+C` nella finestra del server
3. Esegui di nuovo `START.bat`

---

## 🔄 AGGIORNARE IL PROGRAMMA

Se hai scaricato il programma con Git:
```bash
git pull origin main
python setup.bat
```

Se hai scaricato lo ZIP:
1. Scarica di nuovo lo ZIP da GitHub
2. Sostituisci i file (mantieni i tuoi file CSV)
3. Esegui di nuovo `setup.bat`

---

## 📁 STRUTTURA CARTELLA

```
GoogleMapsScraper_Ben/
│
├── 📄 setup.bat              ← ESEGUI QUESTO PER INSTALLARE
├── 📄 START.bat              ← ESEGUI QUESTO PER AVVIARE
│
├── 📄 main.py                (Script principale scraping)
├── 📄 api_server.py          (Server web + API)
├── 📄 web-interface.html     (Interfaccia grafica)
├── 📄 requirements.txt       (Lista dipendenze)
│
├── 📄 LEGGIMI_WINDOWS.md     ← QUESTA GUIDA
├── 📄 README.md              (Documentazione completa)
│
└── 📊 result.csv             (Risultati salvati qui)
```

---

## 💡 CONSIGLI PER SURFACE LAPTOP GO

### ⚡ Ottimizzazione Performance
Il Surface Laptop Go ha hardware limitato. Ecco come ottimizzare:

1. **Chiudi altre applicazioni** mentre usi il programma
2. **Limita i risultati**: Non cercare più di 50-100 risultati alla volta
3. **Usa la modalità risparmio energetico**:
   - Nel file `main.py` il browser si apre in modalità visibile
   - Questo è normale e serve per evitare il rilevamento da Google

### 🔋 Gestione Batteria
- Collega il Surface alla corrente durante lo scraping
- Le ricerche consumano batteria (browser + CPU)

### 💾 Spazio su Disco
- Il programma occupa circa 500MB (incluso Chromium)
- I file CSV sono molto leggeri (pochi KB)

---

## 🛡️ NOTE LEGALI

⚠️ **Importante**:
- Questo tool è per **scopi educativi e di ricerca**
- Rispetta i [Terms of Service di Google Maps](https://www.google.com/intl/it/help/terms_maps/)
- Non sovraccaricare i server con troppe richieste
- Usa i dati nel rispetto della privacy (GDPR)

---

## 📞 SUPPORTO

Hai problemi?
- 🐛 Apri una Issue su GitHub
- 💬 Contatta: [@rickyvale04](https://github.com/rickyvale04)

---

## ✅ CHECKLIST PRE-UTILIZZO

Prima di usare il programma, verifica:

- [ ] Python 3.9 o 3.10 installato
- [ ] Python aggiunto al PATH
- [ ] `setup.bat` eseguito con successo
- [ ] Nessun errore durante l'installazione
- [ ] `START.bat` avvia il server
- [ ] Browser si apre su http://localhost:5000

Se tutti i punti sono ✅, sei pronto! 🎉

---

**Made with ❤️ for easy use on Surface Laptop Go**
