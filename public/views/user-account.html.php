<!DOCTYPE html>
<html lang="pl">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Moje konto — SmakPlan</title>

    <link rel="stylesheet" href="../css/user-account-style.css">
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
<a class="side-link" href="/"><img src="../assets/user-account/nav-home.svg" alt="">Pulpit</a>
<a class="side-link" href="/planner"><img src="../assets/user-account/nav-planner.svg" alt="">Planer posiłków</a>
<a class="side-link" href="/shopping"><img src="../assets/user-account/nav-shopping.svg" alt="">Zakupy i Spiżarnia</a>
<a class="side-link" href="/recipes"><img src="../assets/user-account/nav-recipes.svg" alt="">Przepisy</a>
                </nav>
            </div>
            <div class="side-foot">
                <a class="side-link" href="/settings"><img src="../assets/user-account/nav-settings.svg" alt="">Ustawienia</a>
                <a class="side-user" href="/account">
                    <img class="side-avatar" src="../assets/user-account/avatar.png" alt="">
                    <span class="side-who"><b>Anna Kowalska</b><i>Plan aktywny</i></span>
                    <img class="side-chev" src="../assets/user-account/chevron.svg" alt="">
                </a>
            </div>
        </aside>
        <header class="topbar">
            <div class="search">
                <img src="../assets/user-account/search.svg" alt="">
                <span>Szukaj dań, przepisów lub składników...</span>
            </div>
            <div class="top-actions">
                <a class="top-bell" href="#"><img src="../assets/user-account/bell.svg" alt="Powiadomienia"><i></i></a>
                <a class="top-new" href="/recipe-add"><img src="../assets/user-account/plus-white.svg" alt="">Nowy przepis</a>
                <a href="/account"><img class="top-avatar" src="../assets/user-account/avatar.png" alt="Konto"></a>
            </div>
        </header>
    </div>

    <div class="view-mobile">
        <header class="m-header">
            <div class="m-brand">
                <span class="m-logo"><img src="../assets/user-account/m-logo.svg" alt=""></span>
                <span><b>SmakPlan</b><i>Konto</i></span>
            </div>
            <div class="m-actions">
                <a class="m-bell" href="#"><img src="../assets/user-account/m-bell.svg" alt="Powiadomienia"><i></i></a>
                <a class="m-profile" href="/account"><span><img src="../assets/user-account/m-profile.svg" alt="Konto"></span></a>
            </div>
        </header>
        <nav class="m-nav">
<a class="m-link" href="/"><img src="../assets/user-account/m-home.svg" alt=""><span>Pulpit</span></a>
<a class="m-link" href="/planner"><img src="../assets/user-account/m-planner.svg" alt=""><span>Planer</span></a>
<a class="m-link" href="/shopping"><img src="../assets/user-account/m-shopping.svg" alt=""><span>Zakupy</span></a>
<a class="m-link" href="/recipes"><img src="../assets/user-account/m-recipes.svg" alt=""><span>Przepisy</span></a>
        </nav>
    </div>

    <main class="main">
        <div class="page">
            <header class="page-head">
                <h1>Moje konto</h1>
                <p>Twój profil i preferencje. Mniej marnowania zaczyna się od dobrego planu.</p>
            </header>

            <section class="card profile">
                <img class="profile-photo" src="../assets/user-account/avatar.png" alt="Anna Kowalska">
                <div class="profile-info">
                    <h2>Anna Kowalska</h2>
                    <p>anna.kowalska@example.com</p>
                    <span class="chip"><img src="../assets/user-account/check.svg" alt="">Konto zweryfikowane</span>
                </div>
                <div class="profile-photo-actions">
                    <button class="btn" type="button">Zmień zdjęcie</button>
                    <p>JPG lub PNG, do 5 MB</p>
                </div>
            </section>

            <div class="cols">
                <div class="stack">
                    <section class="card">
                        <h2>Dane osobowe</h2>
                        <p class="sub">Dane, dzięki którym jesteśmy w kontakcie.</p>
                        <div class="fields">
                            <label class="field">Imię<input type="text" value="Anna"></label>
                            <label class="field">Nazwisko<input type="text" value="Kowalska"></label>
                        </div>
                        <div class="fields fields-wide">
                            <label class="field">Adres e-mail<input type="email" value="anna.kowalska@example.com"></label>
                            <label class="field">Język aplikacji
                                <select>
                                    <option>Polski</option>
                                    <option>English</option>
                                </select>
                            </label>
                        </div>
                    </section>

                    <section class="card">
                        <h2>Preferencje żywieniowe</h2>
                        <p class="sub">Uwzględnię je w przepisach i kolejnych planach posiłków.</p>
                        <div class="fields">
                            <label class="field">Sposób odżywiania
                                <select>
                                    <option>Zbilansowana</option>
                                    <option>Wegetariańska</option>
                                    <option>Wegańska</option>
                                </select>
                            </label>
                            <label class="field">Dzienny cel energetyczny<input type="text" value="2 100 kcal"></label>
                        </div>
                        <p class="label">Wykluczone składniki i alergeny</p>
                        <div class="chips">
                            <span class="chip chip-lg"><img src="../assets/user-account/check.svg" alt="">Brak wykluczeń</span>
                            <a class="chip chip-lg chip-outline" href="#"><img src="../assets/user-account/plus.svg" alt="">Dodaj</a>
                        </div>
                        <hr>
                        <div class="toggle-row">
                            <div>
                                <p class="toggle-title">Przypomnienia o terminie ważności</p>
                                <p class="toggle-sub">Powiadomienie 2 dni przed upływem terminu.</p>
                            </div>
                            <img src="../assets/user-account/toggle-on.svg" alt="Włączone">
                        </div>
                    </section>
                </div>

                <div class="stack">
                    <section class="card">
                        <h2 class="h-sm">Gospodarstwo domowe</h2>
                        <p class="sub">Planuj zakupy dla właściwej liczby osób.</p>
                        <label class="field">Liczba domowników
                            <select>
                                <option>2 osoby</option>
                                <option>1 osoba</option>
                                <option>3 osoby</option>
                                <option>4 osoby</option>
                            </select>
                        </label>
                        <button class="btn btn-block" type="button">Zaproś domownika</button>
                        <p class="note">Wspólna spiżarnia i jedna lista zakupów.</p>
                    </section>

                    <section class="card card-green">
                        <h2 class="h-xs">Dobry plan, mniej strat</h2>
                        <p class="sub">Zaglądaj do spiżarni przed zakupami. To, co już masz, wykorzystaj najpierw.</p>
                        <a class="more" href="/shopping">Zobacz swoją spiżarnię<img src="../assets/user-account/arrow.svg" alt=""></a>
                    </section>

                    <section class="card">
                        <div class="card-top">
                            <h2 class="h-sm">Bezpieczeństwo</h2>
                            <img src="../assets/user-account/lock.svg" alt="">
                        </div>
                        <p class="sub">Zarządzaj hasłem i dostępem do konta.</p>
                        <div class="security">
                            <button class="btn" type="button">Zmień hasło</button>
                            <a class="logout" href="#">Wyloguj się</a>
                        </div>
                    </section>
                </div>
            </div>

            <footer class="save-bar">
                <div>
                    <p class="save-title">Twój plan dopasuje się do Ciebie.</p>
                    <p class="save-sub">Zmiany zostaną uwzględnione przy następnym planowaniu.</p>
                </div>
                <div class="save-actions">
                    <button class="btn" type="button">Anuluj</button>
                    <button class="btn btn-primary" type="button">Zapisz zmiany</button>
                </div>
            </footer>
        </div>
    </main>
</body>

</html>
