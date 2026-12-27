<?php
declare(strict_types=1);

require_once __DIR__ . '/includes/helpers.php';

$pageTitle = 'Course Finder';
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= e($pageTitle) ?> - Group 1 Bertahan</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <script src="assets/js/main.js" defer></script>
</head>
<body>
    <a class="skip-link" href="#main">Skip to content</a>
    <header class="site-header">
        <div class="container">
            <p class="brand"><?= e($pageTitle) ?></p>
            <p class="eyebrow">SECV2223 Web Programming</p>
        </div>
    </header>
    <main id="main" class="container">
        <section class="intro" aria-labelledby="page-heading">
            <p class="eyebrow">UTM Admission - Course Finder</p>
            <h1 id="page-heading">Find a programme that fits your goals.</h1>
            <p class="lead">Explore programmes by level and field, compare two options, and save your shortlist.</p>
            <p class="status">Coming soon: this student project is at the starter stage. Programme browsing and account features are not available yet.</p>
        </section>
        <section class="steps" aria-label="Planned applicant journey">
            <article><span class="step-number">01</span><h2>Explore</h2><p>Find programmes by level and field.</p></article>
            <article><span class="step-number">02</span><h2>Compare</h2><p>Review two programmes and their requirements and fees.</p></article>
            <article><span class="step-number">03</span><h2>Save</h2><p>Sign in to keep a shortlist for later.</p></article>
        </section>
    </main>
    <footer class="container site-footer">
        <p>Group 1 Bertahan - educational project. This is not an official admissions service.</p>
    </footer>
</body>
</html>
