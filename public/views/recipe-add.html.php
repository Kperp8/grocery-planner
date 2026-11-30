<!DOCTYPE html>
<html lang="pl">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dodaj nowy przepis — SmakPlan</title>

    <link rel="stylesheet" href="../css/recipe-add-style.css">
</head>

<body>
    <div class="view-desktop">
        <aside class="side">
            <div>
                <div class="side-brand">
                    <p class="side-name">SmakPlan</p>
                    <p class="side-tag">Studio<br>kulinarne</p>
                </div>
                <nav class="side-nav">
<a class="side-link" href="/"><img src="../assets/recipe-add/nav-home.svg" alt="">Pulpit</a>
<a class="side-link" href="/planner"><img src="../assets/recipe-add/nav-planner.svg" alt="">Planer posiłków</a>
<a class="side-link" href="/shopping"><img src="../assets/recipe-add/nav-shopping.svg" alt="">Zakupy i Spiżarnia</a>
<a class="side-link is-active" href="/recipes"><img src="../assets/recipe-add/nav-recipes.svg" alt="">Przepisy</a>
                </nav>
            </div>
            <div class="side-foot">
                <a class="side-link" href="/settings"><img src="../assets/recipe-add/nav-settings.svg" alt="">Ustawienia</a>
                <a class="side-user" href="/account">
                    <img class="side-avatar" src="../assets/recipe-add/avatar.png" alt="">
                    <span class="side-who"><b>Anna Kowalska</b><i>Plan aktywny</i></span>
                    <img class="side-chev" src="../assets/recipe-add/chevron.svg" alt="">
                </a>
            </div>
        </aside>
        <header class="topbar">
            <div class="search">
                <img src="../assets/recipe-add/search.svg" alt="">
                <span>Szukaj dań, przepisów lub składników...</span>
            </div>
            <div class="top-actions">
                <a class="top-bell" href="#"><img src="../assets/recipe-add/bell.svg" alt="Powiadomienia"><i></i></a>
                <a class="top-new" href="/recipe-add"><img src="../assets/recipe-add/plus-white.svg" alt="">Nowy przepis</a>
                <a href="/account"><img class="top-avatar" src="../assets/recipe-add/avatar.png" alt="Konto"></a>
            </div>
        </header>
    </div>

    <div class="view-mobile">
        <header class="m-header">
            <div class="m-brand">
                <span class="m-logo"><img src="../assets/recipe-add/m-logo.svg" alt=""></span>
                <span><b>SmakPlan</b><i>Nowy przepis</i></span>
            </div>
            <div class="m-actions">
                <a class="m-bell" href="#"><img src="../assets/recipe-add/m-bell.svg" alt="Powiadomienia"><i></i></a>
                <a class="m-profile" href="/account"><span><img src="../assets/recipe-add/m-profile.svg" alt="Konto"></span></a>
            </div>
        </header>
        <nav class="m-nav">
<a class="m-link" href="/"><img src="../assets/recipe-add/m-home.svg" alt=""><span>Pulpit</span></a>
<a class="m-link" href="/planner"><img src="../assets/recipe-add/m-planner.svg" alt=""><span>Planer</span></a>
<a class="m-link" href="/shopping"><img src="../assets/recipe-add/m-shopping.svg" alt=""><span>Zakupy</span></a>
<a class="m-link is-active" href="/recipes"><img src="../assets/recipe-add/m-recipes.svg" alt=""><span>Przepisy</span></a>
        </nav>
    </div>

    <main class="main">
        <div class="page">
            <header class="page-head">
                <nav class="crumbs" aria-label="Okruszki">
                    <a href="/recipes">Moja baza przepisów</a>
                    <img src="../assets/recipe-add/breadcrumb.svg" alt="">
                    <span>Nowy przepis</span>
                </nav>
                <h1>Dodaj nowy przepis</h1>
                <p>Zachowaj sprawdzone smaki i wykorzystaj je w kolejnych planach posiłków.</p>
            </header>

            <form class="cols" action="#">
                <div class="stack">
                    <section class="card">
                        <h2>Podstawowe informacje</h2>
                        <label class="field">Nazwa przepisu *<input type="text" value="Krem z dyni i marchewki"></label>
                        <label class="field">Krótki opis<textarea rows="2">Rozgrzewająca zupa z pieczonych warzyw. Prosta, kremowa i idealna na jesienne dni.</textarea></label>
                        <div class="fields">
                            <label class="field">Kategoria *<select aria-label="Kategoria"><option>Śniadanie</option><option selected>Obiad</option><option>Kolacja</option><option>Deser</option><option>Przekąska</option></select></label>
                            <label class="field">Czas przygotowania *<input type="text" value="35 min"></label>
                            <label class="field">Liczba porcji *<input type="text" value="4"></label>
                        </div>
                    </section>

                    <section class="card">
                        <h2>Składniki</h2>
                        <p class="sub">Podaj ilości dla 4 porcji. Dzięki temu dopasuję listę zakupów.</p>
                        <div class="ing-head"><span>Produkt *</span><span>Ilość *</span><span>Jednostka *</span></div>
                    <div class="ing-row">
                        <input type="text" aria-label="Produkt" value="Dynia hokkaido">
                        <input type="text" aria-label="Ilość" value="800">
                        <select aria-label="Jednostka"><option selected>g</option><option>szt.</option><option>ml</option><option>łyżki</option></select>
                        <button class="icon-btn" type="button" aria-label="Usuń składnik"><img src="../assets/recipe-add/bin.svg" alt=""></button>
                    </div>
                    <div class="ing-row">
                        <input type="text" aria-label="Produkt" value="Marchew">
                        <input type="text" aria-label="Ilość" value="2">
                        <select aria-label="Jednostka"><option>g</option><option selected>szt.</option><option>ml</option><option>łyżki</option></select>
                        <button class="icon-btn" type="button" aria-label="Usuń składnik"><img src="../assets/recipe-add/bin.svg" alt=""></button>
                    </div>
                    <div class="ing-row">
                        <input type="text" aria-label="Produkt" value="Bulion warzywny">
                        <input type="text" aria-label="Ilość" value="700">
                        <select aria-label="Jednostka"><option>g</option><option>szt.</option><option selected>ml</option><option>łyżki</option></select>
                        <button class="icon-btn" type="button" aria-label="Usuń składnik"><img src="../assets/recipe-add/bin.svg" alt=""></button>
                    </div>
                    <div class="ing-row">
                        <input type="text" aria-label="Produkt" value="Oliwa z oliwek">
                        <input type="text" aria-label="Ilość" value="2">
                        <select aria-label="Jednostka"><option>g</option><option>szt.</option><option>ml</option><option selected>łyżki</option></select>
                        <button class="icon-btn" type="button" aria-label="Usuń składnik"><img src="../assets/recipe-add/bin.svg" alt=""></button>
                    </div>
                        <button class="add" type="button"><img src="../assets/recipe-add/plus.svg" alt="">Dodaj składnik</button>
                    </section>

                    <section class="card">
                        <h2>Sposób przygotowania</h2>
                        <p class="sub">Opisz przygotowanie krok po kroku.</p>
                        <div class="steps">
                    <div class="step-row">
                        <span class="step-no">1</span>
                        <textarea aria-label="Opis kroku 1" rows="2">Pokrój dynię i marchew. Wymieszaj z oliwą i piecz przez 25 minut w 180°C.</textarea>
                        <button class="icon-btn" type="button" aria-label="Usuń krok"><img src="../assets/recipe-add/bin.svg" alt=""></button>
                    </div>
                    <div class="step-row">
                        <span class="step-no">2</span>
                        <textarea aria-label="Opis kroku 2" rows="2">Przełóż warzywa do garnka, wlej bulion i gotuj 10 minut. Zblenduj na gładki krem.</textarea>
                        <button class="icon-btn" type="button" aria-label="Usuń krok"><img src="../assets/recipe-add/bin.svg" alt=""></button>
                    </div>
                        </div>
                        <button class="add" type="button"><img src="../assets/recipe-add/plus.svg" alt="">Dodaj kolejny krok</button>
                    </section>
                </div>

                <div class="stack">
                    <section class="card">
                        <div class="card-top"><h2>Zdjęcie potrawy</h2><span class="muted">Opcjonalnie</span></div>
                        <div class="drop">
                            <img src="../assets/recipe-add/upload.svg" alt="">
                            <p>Przeciągnij zdjęcie tutaj</p>
                            <button class="btn" type="button">Wybierz zdjęcie</button>
                        </div>
                        <p class="muted">JPG lub PNG, maks. 5 MB</p>
                    </section>

                    <section class="card">
                        <h2>Twoja baza przepisów</h2>
                        <span class="chip"><img src="../assets/recipe-add/lock.svg" alt="">Tylko dla Ciebie</span>
                        <p class="sub">Przepis zapiszesz w swojej prywatnej kolekcji. Nie będzie widoczny dla innych.</p>
                        <hr>
                        <label class="check"><input type="checkbox">Dodaj do ulubionych</label>
                        <p class="muted">Po zapisaniu użyjesz go w planerze posiłków.</p>
                    </section>

                    <aside class="tip">
                        <h2>Gotuj bez marnowania</h2>
                        <p>Dodawaj składniki osobno, z ilością i jednostką. Dzięki temu łatwiej dopasujesz zakupy do zapasów w spiżarni.</p>
                    </aside>
                </div>

                <div class="actions">
                    <div>
                        <p class="req">* Pola wymagane</p>
                        <p class="muted">Nie wszystko gotowe? Zapisz przepis jako szkic.</p>
                    </div>
                    <div class="actions-btns">
                        <a class="btn" href="/recipes">Anuluj</a>
                        <button class="btn" type="button">Zapisz szkic</button>
                        <button class="btn btn-primary" type="submit">Dodaj przepis do bazy</button>
                    </div>
                </div>
            </form>
        </div>
    </main>
</body>

</html>
