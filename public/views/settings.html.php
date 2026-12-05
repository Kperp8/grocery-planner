<!DOCTYPE html>
<html lang="pl">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ustawienia — SmakPlan</title>

    <link rel="stylesheet" href="../css/settings-style.css">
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
<a class="side-link" href="/"><img src="../assets/settings/nav-home.svg" alt="">Pulpit</a>
<a class="side-link" href="/planner"><img src="../assets/settings/nav-planner.svg" alt="">Planer posiłków</a>
<a class="side-link" href="/shopping"><img src="../assets/settings/nav-shopping.svg" alt="">Zakupy i Spiżarnia</a>
<a class="side-link" href="/recipes"><img src="../assets/settings/nav-recipes.svg" alt="">Przepisy</a>
                </nav>
            </div>
            <div class="side-foot">
                <a class="side-link is-active" href="/settings"><img src="../assets/settings/nav-settings.svg" alt="">Ustawienia</a>
                <a class="side-user" href="/account">
                    <img class="side-avatar" src="../assets/settings/avatar.png" alt="">
                    <span class="side-who"><b>Anna Kowalska</b><i>Plan aktywny</i></span>
                    <img class="side-chev" src="../assets/settings/chevron.svg" alt="">
                </a>
            </div>
        </aside>
        <header class="topbar">
            <div class="search">
                <img src="../assets/settings/search.svg" alt="">
                <span>Szukaj dań, przepisów lub składników...</span>
            </div>
            <div class="top-actions">
                <a class="top-bell" href="#"><img src="../assets/settings/bell.svg" alt="Powiadomienia"><i></i></a>
                <a class="top-new" href="/recipe-add"><img src="../assets/settings/plus-white.svg" alt="">Nowy przepis</a>
                <a href="/account"><img class="top-avatar" src="../assets/settings/avatar.png" alt="Konto"></a>
            </div>
        </header>
    </div>

    <div class="view-mobile">
        <header class="m-header">
            <div class="m-brand">
                <span class="m-logo"><img src="../assets/settings/m-logo.svg" alt=""></span>
                <span><b>SmakPlan</b><i>Ustawienia</i></span>
            </div>
            <div class="m-actions">
                <a class="m-bell" href="#"><img src="../assets/settings/m-bell.svg" alt="Powiadomienia"><i></i></a>
                <a class="m-profile" href="/account"><span><img src="../assets/settings/m-profile.svg" alt="Konto"></span></a>
            </div>
        </header>
        <nav class="m-nav">
<a class="m-link" href="/"><img src="../assets/settings/m-home.svg" alt=""><span>Pulpit</span></a>
<a class="m-link" href="/planner"><img src="../assets/settings/m-planner.svg" alt=""><span>Planer</span></a>
<a class="m-link" href="/shopping"><img src="../assets/settings/m-shopping.svg" alt=""><span>Zakupy</span></a>
<a class="m-link" href="/recipes"><img src="../assets/settings/m-recipes.svg" alt=""><span>Przepisy</span></a>
        </nav>
    </div>

    <main class="main">
        <div class="page">
            <header class="page-head">
                <p class="eyebrow">Twoja codzienność, po Twojemu</p>
                <h1>Ustawienia</h1>
                <p class="lead">Dopasuj planowanie zakupów do swojego domu.</p>
            </header>

            <div class="layout">
                <aside class="menu">
                    <nav>
                        <a class="menu-item is-active" href="/settings"><b>Preferencje</b><span>Wszystko, co ułatwia planowanie</span></a>
                        <a class="menu-item" href="/account"><b>Konto i bezpieczeństwo</b><span>Dane konta i hasło</span></a>
                        <a class="menu-item" href="#"><b>Prywatność i dane</b><span>Twoje dane pod kontrolą</span></a>
                    </nav>
                    <hr>
                    <p class="help">Potrzebujesz pomocy?</p>
                    <a class="help-link" href="#">Centrum pomocy ↗</a>
                    <div class="tip">
                        <p class="tip-title">Mała zmiana,<br>duża różnica.</p>
                        <p>Dobre ustawienia to zakupy bez nadmiaru i więcej wykorzystanych produktów.</p>
                    </div>
                </aside>

                <div class="content">
                <section class="card">
                    <div class="card-head">
                        <span class="card-icon"><img src="../assets/settings/icon-home.svg" alt=""></span>
                        <div>
                            <h2>Twój dom</h2>
                            <p>Kilka szczegółów, dzięki którym lepiej dobierzemy ilości produktów.</p>
                        </div>
                    </div>
                    <div class="row row-fields">
                        <label class="field">Liczba domowników<select><option>2 osoby</option><option>1 osoba</option><option>3 osoby</option><option>4 osoby</option><option>5 osób</option></select></label>
                        <label class="field">Waluta<select><option>PLN — polski złoty</option><option>EUR — euro</option></select></label>
                        <label class="field">Początek tygodnia<select><option>Poniedziałek</option><option>Niedziela</option></select></label>
                    </div>
                </section>
                <section class="card">
                    <div class="card-head">
                        <span class="card-icon"><img src="../assets/settings/icon-cart.svg" alt=""></span>
                        <div>
                            <h2>Planowanie zakupów</h2>
                            <p>Mniej przypadkowych zakupów. Więcej tego, czego naprawdę potrzebujesz.</p>
                        </div>
                    </div>
                    <div class="row">
                        <div><span class="row-title">Planuj zakupy na</span><span class="row-sub">Tyle dni uwzględnimy przy tworzeniu listy.</span></div>
                        <select><option>7 dni</option><option>3 dni</option><option>5 dni</option><option>14 dni</option></select>
                    </div>
                    <div class="row">
                        <div><span class="row-title">Tygodniowy budżet</span><span class="row-sub">Pomoże Ci kontrolować wydatki na żywność.</span></div>
                        <label class="budget"><input type="text" value="250"><span>zł / tydzień</span></label>
                    </div>
                    <div class="row">
                        <div><span class="row-title">Najpierw wykorzystuj zapasy</span><span class="row-sub">Uwzględniaj produkty, które masz już w domu.</span></div>
                        <img class="toggle" src="../assets/settings/toggle-on.svg" alt="Włączone">
                    </div>
                </section>
                <section class="card">
                    <div class="card-head">
                        <span class="card-icon"><img src="../assets/settings/icon-bell.svg" alt=""></span>
                        <div>
                            <h2>Przypomnienia</h2>
                            <p>Dobre wyczucie czasu to mniej zmarnowanego jedzenia.</p>
                        </div>
                    </div>
                    <div class="row">
                        <div><span class="row-title">Zbliżający się termin ważności</span><span class="row-sub">Przypomnij, zanim produkt straci świeżość.</span></div>
                        <div class="pair"><select><option>2 dni przed</option><option>1 dzień przed</option><option>3 dni przed</option></select><img class="toggle" src="../assets/settings/toggle-on.svg" alt="Włączone"></div>
                    </div>
                    <div class="row">
                        <div><span class="row-title">Czas na zaplanowanie zakupów</span><span class="row-sub">W każdą niedzielę o 18:00.</span></div>
                        <img class="toggle" src="../assets/settings/toggle-on.svg" alt="Włączone">
                    </div>
                    <div class="row">
                        <div><span class="row-title">Wskazówki i inspiracje e-mail</span></div>
                        <img class="toggle" src="../assets/settings/toggle-off.svg" alt="Wyłączone">
                    </div>
                </section>

                    <div class="save">
                        <p>Zmiany zostaną zastosowane po zapisaniu.</p>
                        <div>
                            <button class="btn" type="button">Anuluj</button>
                            <button class="btn btn-primary" type="button">Zapisz zmiany</button>
                        </div>
                    </div>

                    <div class="info">
                        <img src="../assets/settings/check-circle.svg" alt="">
                        <div>
                            <p class="info-title">Twój plan, mniej marnowania</p>
                            <p>Na podstawie tych preferencji dopasujemy kolejne listy zakupów do Twojego domu.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
</body>

</html>
