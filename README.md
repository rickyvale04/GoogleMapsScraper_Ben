# Google Maps Scraper

Estrai automaticamente dati aziendali da Google Maps.

---

## INSTALLAZIONE (Windows / Surface Laptop Go)

### Passo 1: Scarica questo repository
```bash
git clone https://github.com/rickyvale04/GoogleMapsScraper_Ben.git
cd GoogleMapsScraper_Ben
```

O scarica lo ZIP e estrailo.

### Passo 2: Installa tutto
Doppio click su:
```
INSTALL_EVERYTHING.bat
```

Aspetta 3-7 minuti. L'installer scarica e installa:
- Python 3.10
- Tutte le librerie necessarie
- Browser Chromium

**Non serve installare NULLA manualmente!**

---

## UTILIZZO

### Passo 1: Avvia il programma
Doppio click su:
```
START.bat
```

### Passo 2: Apri il browser
Vai su:
```
http://localhost:5000
```

### Passo 3: Usa l'interfaccia
1. **Query**: Scrivi cosa cerchi (es: "ristoranti Milano")
2. **Citta'**: Scrivi le citta' separate da virgola (es: "Milano, Roma, Napoli")
3. **Risultati**: Quanti ne vuoi (es: 50)
4. **Clicca**: "Avvia Ricerca"
5. **Aspetta**: Il browser si apre e scrolla automaticamente
6. **Scarica**: Il file CSV con i dati

---

## DATI ESTRATTI

Per ogni attivita' trovi:
- Nome
- Indirizzo
- Telefono
- Sito web
- Recensioni (numero e media)
- Orari
- Tipo di attivita'

Tutto salvato in CSV (apribile con Excel).

---

## PROBLEMI COMUNI

**"Python non trovato"**
→ Ri-esegui INSTALL_EVERYTHING.bat

**"Il browser non si apre"**
→ Apri terminale ed esegui: `python -m playwright install chromium`

**"Nessun risultato"**
→ Assicurati di inserire almeno una citta' nel campo "Citta'"

**"Errore connessione localhost:5000"**
→ Controlla che START.bat sia in esecuzione

---

## FILE IMPORTANTI

- `INSTALL_EVERYTHING.bat` - Installer (esegui questo prima!)
- `START.bat` - Launcher (esegui questo per avviare)
- `QUICK_START.txt` - Guida rapida
- `LEGGIMI_WINDOWS.md` - Guida dettagliata

---

## ESEMPIO

```
Query: "pizzerie"
Citta': "Roma, Milano, Napoli"
Risultati: 50

Risultato: File CSV con 50+ pizzerie da Roma, Milano e Napoli!
```

---

## LICENZA

MIT License - Vedi LICENSE file

---

**Made for Surface Laptop Go | Versione 2.0**
