# 🗺️ Google Maps Scraper - Guida per Windows / Surface Laptop Go

## 🎯 INSTALLAZIONE ULTRA-FACILE - 2 PASSI TOTALI!

### ✅ **PASSO 1: Scarica il programma da GitHub**

**Opzione A - Con Git** (raccomandato):
```bash
git clone https://github.com/rickyvale04/GoogleMapsScraper_Ben.git
cd GoogleMapsScraper_Ben
```

**Opzione B - Download ZIP**:
1. Vai su: https://github.com/rickyvale04/GoogleMapsScraper_Ben
2. Clicca **"Code"** → **"Download ZIP"**
3. Estrai lo ZIP in una cartella (es: `C:\GoogleMapsScraper_Ben`)
4. Apri la cartella estratta

### ✅ **PASSO 2: Esegui l'installazione automatica**

1. **Doppio click** su `INSTALL_EVERYTHING.bat`
2. Aspetta 3-7 minuti (installa Python + tutto il necessario)
3. Quando vedi **"INSTALLAZIONE COMPLETATA CON SUCCESSO!"** sei pronto! ✅

**✨ Questo installer fa TUTTO per te:**
- ✅ Scarica e installa Python 3.10 automaticamente
- ✅ Installa tutte le librerie Python necessarie
- ✅ Installa il browser Chromium per Playwright
- ✅ Configura tutto perfettamente

**📝 Nota:** Non serve installare nulla manualmente! L'installer fa tutto!

---

## 🚀 COME USARE IL PROGRAMMA

### **Interfaccia Web** (Modo più facile! 😊)

1. **Doppio click** su `START.bat`
2. Aspetta che appaia "Running on http://127.0.0.1:5000"
3. Apri il browser e vai su: **http://localhost:5000**
4. Usa l'interfaccia grafica! 🎨

**Nella pagina web:**
- Scrivi la tua ricerca (es: "ristoranti Milano", "hotel Roma")
- Scegli quanti risultati vuoi (1-100)
- Clicca **"Avvia Ricerca"**
- Aspetta che il browser si apra automaticamente
- Scarica il file CSV con i risultati! 📊

### **Linea di Comando** (Per utenti avanzati)

Apri il **Prompt dei Comandi** nella cartella del programma:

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
| **store_shopping** | Shopping in negozio | "Yes/No" |
| **in_store_pickup** | Ritiro in negozio | "Yes/No" |
| **store_delivery** | Consegna | "Yes/No" |
| **introduction** | Descrizione | "Cucina tradizionale..." |

I risultati vengono salvati in formato **CSV** (apribile con Excel).

---

## ❓ PROBLEMI COMUNI & SOLUZIONI

### ⚠️ "Installazione fallita" o "Download fallito"
**Soluzione**:
1. Controlla la connessione internet (l'installer scarica Python da internet)
2. Disattiva temporaneamente l'antivirus (potrebbe bloccare il download)
3. Esegui `INSTALL_EVERYTHING.bat` come Amministratore:
   - Tasto destro → "Esegui come amministratore"
4. Ri-esegui `INSTALL_EVERYTHING.bat`

### ⚠️ "Il programma si chiude subito"
**Soluzione**:
1. Ri-esegui `INSTALL_EVERYTHING.bat` per verificare l'installazione
2. Controlla che l'installazione sia completata con successo
3. Leggi i messaggi di errore nella finestra nera

### ⚠️ "Il browser non si apre" o "Playwright non funziona"
**Soluzione**:
1. Apri il terminale nella cartella del programma
2. Esegui manualmente: `python -m playwright install chromium`
3. Riprova a eseguire il programma

### ⚠️ "Errore: ModuleNotFoundError"
**Soluzione**:
1. Ri-esegui `INSTALL_EVERYTHING.bat`
2. Aspetta che finisca completamente (non chiudere la finestra!)

### ⚠️ "Il server è già in esecuzione" o "Porta 5000 occupata"
**Soluzione**:
1. Chiudi la finestra nera (terminale) precedente
2. O premi `CTRL+C` nella finestra del server
3. Esegui di nuovo `START.bat`

### ⚠️ "Python installato ma non funziona"
**Soluzione**:
1. Chiudi TUTTE le finestre
2. **Riavvia il computer**
3. Ri-esegui `INSTALL_EVERYTHING.bat`

---

## 🔄 AGGIORNARE IL PROGRAMMA

### Se hai usato Git:
```bash
git pull origin main
INSTALL_EVERYTHING.bat
```

### Se hai scaricato lo ZIP:
1. Scarica di nuovo lo ZIP da GitHub
2. Estrai in una nuova cartella (o sostituisci i file)
3. **Mantieni** i tuoi file CSV (result.csv, ecc.)
4. Esegui `INSTALL_EVERYTHING.bat` nella nuova cartella

---

## 📁 STRUTTURA CARTELLA

```
GoogleMapsScraper_Ben/
│
├── 📄 INSTALL_EVERYTHING.bat  ← ESEGUI QUESTO PER INSTALLARE
├── 📄 START.bat               ← ESEGUI QUESTO PER AVVIARE
│
├── 📄 main.py                 (Script principale scraping)
├── 📄 api_server.py           (Server web + API)
├── 📄 web-interface.html      (Interfaccia grafica)
├── 📄 requirements.txt        (Lista dipendenze)
│
├── 📄 LEGGIMI_WINDOWS.md      ← QUESTA GUIDA
├── 📄 QUICK_START.txt         (Guida rapida)
├── 📄 README.md               (Documentazione completa)
│
└── 📊 result.csv              (Risultati salvati qui)
```

---

## 💡 CONSIGLI PER SURFACE LAPTOP GO

### ⚡ Ottimizzazione Performance
Il Surface Laptop Go ha hardware limitato. Ecco come ottimizzare:

1. **Chiudi altre applicazioni** mentre usi il programma
2. **Limita i risultati**: Non cercare più di 50-100 risultati alla volta
3. **Browser visibile**: Il browser si apre in modalità visibile (è normale e necessario)

### 🔋 Gestione Batteria
- **Collega il Surface alla corrente** durante lo scraping
- Le ricerche consumano batteria (browser + CPU)
- Evita di usare il programma a batteria se possibile

### 💾 Spazio su Disco
- Il programma occupa circa **500MB** (include Python + Chromium)
- I file CSV sono molto leggeri (pochi KB per centinaia di risultati)

### 🌡️ Temperatura
- Il Surface potrebbe scaldarsi durante l'uso (è normale)
- Assicurati che le ventole non siano bloccate
- Usa su superficie piana e rigida

---

## 🛡️ NOTE LEGALI E PRIVACY

⚠️ **Importante**:
- Questo tool è per **scopi educativi e di ricerca**
- Rispetta i [Terms of Service di Google Maps](https://www.google.com/intl/it/help/terms_maps/)
- Non sovraccaricare i server con troppe richieste consecutive
- Usa i dati raccolti nel rispetto della privacy (GDPR)
- Non rivendere i dati senza autorizzazione
- Usa il programma responsabilmente

---

## 📞 SUPPORTO E CONTRIBUTI

### Hai problemi?
1. 📖 Leggi questa guida completamente
2. 📋 Controlla la sezione "Problemi Comuni" sopra
3. 🐛 Apri una Issue su GitHub con dettagli dell'errore
4. 💬 Contatta: [@rickyvale04](https://github.com/rickyvale04)

### Vuoi contribuire?
- 🌟 Metti una stella al repository
- 🐛 Segnala bug o problemi
- 💡 Suggerisci nuove funzionalità
- 🔧 Invia Pull Request con miglioramenti

---

## ✅ CHECKLIST PRE-UTILIZZO

Prima di usare il programma per la prima volta, verifica:

- [ ] Scaricato il programma da GitHub
- [ ] Eseguito `INSTALL_EVERYTHING.bat`
- [ ] Visto il messaggio "INSTALLAZIONE COMPLETATA CON SUCCESSO!"
- [ ] Nessun errore durante l'installazione
- [ ] `START.bat` avvia il server senza errori
- [ ] Browser aperto su http://localhost:5000
- [ ] Interfaccia web visibile e funzionante

Se tutti i punti sono ✅, sei pronto per iniziare! 🎉

---

## 🎯 ESEMPIO PRATICO

### Scenario: Vuoi trovare 50 pizzerie a Roma

1. **Doppio click** su `START.bat`
2. Vai su **http://localhost:5000**
3. Nel campo ricerca scrivi: **"pizzerie Roma"**
4. Nel campo quantità metti: **50**
5. Click su **"Avvia Ricerca"**
6. Aspetta 3-5 minuti (il browser si apre e scrolla automaticamente)
7. Quando finisce, clicca **"Scarica CSV"**
8. Apri il file con **Excel** e analizza i dati! 📊

**Risultato:**
Un file CSV con nome, indirizzo, telefono, sito web, recensioni di 50+ pizzerie a Roma!

---

## 🚀 TIPS & TRICKS

### Per risultati migliori:
- **Sii specifico**: "ristoranti giapponesi Milano centro" meglio di "ristoranti"
- **Usa città specifiche**: "pizzerie Roma" meglio di "pizzerie Italia"
- **Inizia con pochi risultati**: Fai test con 10-20 risultati prima di fare ricerche grandi

### Per velocizzare:
- Chiudi tutte le schede del browser (Chrome, Edge, ecc.)
- Chiudi applicazioni pesanti (Photoshop, giochi, ecc.)
- Non usare il computer durante la ricerca

### Per organizzare i dati:
- Usa nomi file descrittivi: `-o ristoranti_milano_2024.csv`
- Usa `--append` per aggiungere a ricerche esistenti
- Crea cartelle per progetti diversi

---

## ⚙️ CONFIGURAZIONE AVANZATA

### Modificare il numero di risultati di default
Modifica `main.py` alla riga 262:
```python
total = args.total or 20  # Cambia 20 con il tuo numero preferito
```

### Cambiare la porta del server web
Modifica `api_server.py` alla fine del file:
```python
app.run(host='0.0.0.0', port=5000, debug=True)  # Cambia 5000
```

### Usare Chrome invece di Chromium
Il programma usa automaticamente Chrome su Windows se installato.

---

**Made with ❤️ for Surface Laptop Go**

**Versione:** 2.0 - Installazione automatica completa
**Data:** Gennaio 2024
**Autore:** [@rickyvale04](https://github.com/rickyvale04)

---

> 💡 **Suggerimento finale:** Salva questa guida! Potrebbe esserti utile in futuro.
