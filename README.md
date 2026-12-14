# The Dockyard Case

Escape room w pierwszej osobie zrobiony w **Unreal Engine 5.8** (tylko Blueprinty) jako projekt zaliczeniowy z przedmiotu *Silniki gier*.

Gracz budzi się zamknięty w gabinecie detektywa nad dokami. Ma 10 minut, żeby znaleźć trzy części losowego kodu do sejfu, zdobyć klucz i wyjść przez drzwi na piętrze.

## Sterowanie
| Klawisz | Akcja |
|---|---|
| WASD / mysz | ruch, rozglądanie się |
| E | interakcja / zamknięcie okna |
| LPM (przytrzymaj) | obracanie oglądanego przedmiotu |
| LPM (klik) | podniesienie / wybór (np. klucz w kubku) |
| Q | zamknięcie wszystkich okien |

## Najważniejsze elementy
- `Content/Dockyard/Blueprints` – `BP_EscapeGameMode` (czas, losowy kod, wygrana/przegrana, menu, wstęp), `BP_Hotspot` (interakcje), `BP_CodeItem`, `BP_CupItem` (przedmioty 3D do obracania).
- `Content/Dockyard/UI` – menu główne (noir, grafiki w `Textures/Menu`), wstęp, notatki, klawiatura sejfu, ekran końcowy.
- `Content/FirstPerson/Blueprints/BP_FirstPersonCharacter` – gracz, ekwipunek, podświetlanie, oglądanie przedmiotów.
- Mapa: `Content/DetectiveOffice/Levels/L_DetectiveOffice`.

## Uruchomienie
1. Zainstaluj [Git LFS](https://git-lfs.com) i sklonuj repo (`git clone`, potem `git lfs pull`).
2. Otwórz `PROJEKT_ROOM.uproject` w Unreal Engine 5.8.
3. Build gry: `Zbuduj_Gre.bat` (wynik w `Documents\GRA`).

Gra po polsku, tytuł po angielsku. Assety otoczenia (Detective Office) pochodzą z Fab i podlegają licencji Fab, dlatego repo jest prywatne.
