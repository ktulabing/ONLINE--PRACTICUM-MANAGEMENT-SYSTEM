<?php
/**
 * Build a Hostinger-safe zip: forward-slash paths, explicit folders, NO wrapping root folder.
 * Extract this zip INSIDE public_html (not one level above).
 *
 * Usage: php tools/build-hostinger-zip.php
 */
declare(strict_types=1);

$root = dirname(__DIR__);
$outDir = dirname($root);
$outZip = $outDir . DIRECTORY_SEPARATOR . 'EXTRACT_IN_PUBLIC_HTML.zip';
$alsoCopy = $outDir . DIRECTORY_SEPARATOR . 'amaccmanagementsystem.zip';

$excludeDirs = [
    '.git' => true,
    '.cursor' => true,
    '.idea' => true,
    '.vscode' => true,
    'agent-transcripts' => true,
    'node_modules' => true,
    'tests' => true,
    '_zip_extract_test' => true,
];

$excludeFiles = [
    'hostinger.deploy.json' => true, // FTP password — keep on your PC only
];

$excludeNamePatterns = [
    '/\.zip$/i',
    '/^debug-.*\.log$/i',
    '/^tmp_.*\.php$/i',
];

function shouldExclude(string $relative, array $excludeDirs, array $excludeFiles, array $patterns): bool
{
    $relative = str_replace('\\', '/', $relative);
    $parts = explode('/', $relative);
    foreach ($parts as $part) {
        if (isset($excludeDirs[$part])) {
            return true;
        }
    }
    $base = basename($relative);
    if (isset($excludeFiles[$base])) {
        return true;
    }
    foreach ($patterns as $pattern) {
        if (preg_match($pattern, $base)) {
            return true;
        }
    }
    return false;
}

if (!class_exists('ZipArchive')) {
    fwrite(STDERR, "ERROR: PHP zip extension missing.\n");
    exit(1);
}

$files = [];
$dirs = [];

$iterator = new RecursiveIteratorIterator(
    new RecursiveDirectoryIterator($root, FilesystemIterator::SKIP_DOTS)
);

foreach ($iterator as $fileInfo) {
    /** @var SplFileInfo $fileInfo */
    $full = $fileInfo->getPathname();
    $relative = substr($full, strlen($root) + 1);
    $relative = str_replace('\\', '/', $relative);

    if (shouldExclude($relative, $excludeDirs, $excludeFiles, $excludeNamePatterns)) {
        continue;
    }

    if ($fileInfo->isDir()) {
        $dirs[$relative] = true;
        continue;
    }

    if (!$fileInfo->isFile()) {
        continue;
    }

    $files[$relative] = $full;
    $dir = dirname($relative);
    while ($dir !== '.' && $dir !== '' && $dir !== '/') {
        $dirs[$dir] = true;
        $dir = dirname($dir);
    }
}

ksort($dirs);
ksort($files);

if (is_file($outZip)) {
    unlink($outZip);
}

$zip = new ZipArchive();
if ($zip->open($outZip, ZipArchive::CREATE | ZipArchive::OVERWRITE) !== true) {
    fwrite(STDERR, "ERROR: Cannot create $outZip\n");
    exit(1);
}

// Instruction file first (shows at top in many File Managers)
$instructions = <<<'TXT'
!!! BASAHIN MO MUNA !!!

Paano i-extract sa Hostinger (IMPORTANT):

1. Buksan ang File Manager
2. Pumunta sa folder na: public_html
3. I-UPLOAD ang file na ito: EXTRACT_IN_PUBLIC_HTML.zip
4. Right-click ang zip -> Extract / Unzip
5. Dapat DIRECT sa public_html lumabas ang index.php, assets/, vendor/, views/
   MALI kung may folder: public_html/amaccmanagementsystem/...
   MALI kung may folder: public_html/EXTRACT_IN_PUBLIC_HTML/...

Kung may extra folder pagkatapos mag-extract:
- Buksan ang extra folder
- Select ALL files/folders sa loob
- MOVE / Cut-Paste pataas papunta sa public_html
- I-delete ang empty extra folder at ang .zip

Pagkatapos:
- I-delete ang .zip
- Bisitahin: https://ama-ojtportal.com/auth.php
TXT;
$zip->addFromString('!!!BASAHIN_MO.txt', $instructions);

foreach (array_keys($dirs) as $dir) {
    $zip->addEmptyDir($dir);
}

foreach ($files as $relative => $full) {
    if (!$zip->addFile($full, $relative)) {
        fwrite(STDERR, "WARN: failed to add $relative\n");
    }
}

$zip->close();

$sizeMb = round(filesize($outZip) / 1048576, 2);
copy($outZip, $alsoCopy);

echo "Created: $outZip ({$sizeMb} MB)\n";
echo "Also:    $alsoCopy\n";
echo "Files:   " . count($files) . " (+ " . count($dirs) . " folders)\n";

// Self-check
$check = new ZipArchive();
$check->open($outZip, ZipArchive::RDONLY);
$need = [
    'index.php',
    'auth.php',
    'assets/css/style.css',
    'bootstrap/mailer.php',
    'lib/phpmailer/PHPMailer.php',
    'vendor/autoload.php',
    '!!!BASAHIN_MO.txt',
];
foreach ($need as $name) {
    $ok = $check->locateName($name) !== false;
    echo ($ok ? '[OK] ' : '[MISSING] ') . $name . "\n";
}
$first = $check->getNameIndex(0);
$wrapped = $check->locateName('amaccmanagementsystem/index.php') !== false;
echo 'First entry: ' . $first . "\n";
echo 'Wrapped folder: ' . ($wrapped ? 'YES (BAD)' : 'NO (good)') . "\n";
$check->close();
