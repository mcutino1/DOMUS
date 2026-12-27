<header>
    <p><a href="index.php">Casa Mamì Positano</a></p>

    <nav>
        <ul>
            <li><a href="index.php">Home</a></li>
            <li><a href="casa.php">La casa</a></li>
            <li><a href="prenota.php">Prenota</a></li>
            <li><a href="recensioni.php">Recensioni</a></li>
            <li>
                <a href="account.php">
                    <?php if (isset($_SESSION['nome'], $_SESSION['ruolo'])) { ?>
                        👤 Il mio profilo
                    <?php } else { ?>
                        Registrati
                    <?php } ?>
                </a>
            </li>
        </ul>
    </nav>

    <?php if (isset($_SESSION['nome'], $_SESSION['ruolo'])) { ?>
        <p>
            <?php echo htmlspecialchars($_SESSION['nome']); ?>
            <?php if ($_SESSION['ruolo'] == 'host') { ?>
                (Host)
            <?php } else { ?>
                (Viaggiatore)
            <?php } ?>
        </p>

        <p><a href="logout.php">Esci</a></p>
    <?php } else { ?>
        <p>
            <a href="account.php?azione=login&ruolo=viaggiatore">Accedi come viaggiatore</a>
            <a href="account.php?azione=login&ruolo=host">Accedi come host</a>
        </p>
    <?php } ?>
</header>
