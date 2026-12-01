<#
  MODELE DE DEPLOIEMENT SUR TOMCAT
  ================================
  A copier a la racine d'un projet web (le dossier qui contient pom.xml), puis a adapter :
  il suffit de modifier la zone "A MODIFIER" juste en dessous.

  Ce que fait le script, dans l'ordre :
    1. verifie la configuration (pom.xml, dossier Tomcat, droits d'ecriture, version de Java)
    2. construit le projet avec Maven (mvn clean package) et trouve le .war produit
    3. arrete le service Tomcat
    4. supprime l'ancienne version de l'application (ancien .war, dossier decompresse, cache de Tomcat)
    5. copie le nouveau .war dans webapps
    6. redemarre Tomcat et attend que l'application reponde
    7. ouvre la page de test dans le navigateur
  En cas de probleme, il affiche la fin du journal de Tomcat (logs\catalina*.log).

  Comment le lancer : PowerShell OUVERT EN ADMINISTRATEUR (clic droit > Executer en tant qu'administrateur).
  C'est indispensable pour arreter et demarrer le service Tomcat. Si ton compte peut ecrire dans le dossier
  webapps de Tomcat, tu peux aussi lancer le script sans etre administrateur avec -SansService (copie seulement) :

      cd C:\chemin\vers\ton-projet
      powershell -ExecutionPolicy Bypass -File .\deploy-tomcat.ps1

  Options :
      -SansBuild        ne relance pas Maven : copie le .war deja present dans target\
      -SansService      n'arrete ni ne demarre le service Tomcat (copie seulement, Tomcat doit deja tourner)
      -SansNavigateur   n'ouvre pas le navigateur a la fin
#>
param(
    [switch]$SansBuild,
    [switch]$SansService,
    [switch]$SansNavigateur
)
$ErrorActionPreference = 'Stop'

# ======================================= A MODIFIER =======================================
$NomApp       = 'projetextra'     # nom dans l'adresse : http://localhost:PORT/mon-projet/   ("ROOT" pour la racine)
$PageTest     = 'signin/form'          # route ouverte a la fin pour verifier que tout marche (sans le / du debut)
$Port         = 8585             # port HTTP de ton Tomcat
$TomcatDir    = 'C:\Program Files\Apache Software Foundation\Tomcat 10.1'
$Service      = 'Tomcat10'       # nom du service Windows de Tomcat ('' pour ne jamais y toucher)
$JavaMini     = 17               # version minimale de Java exigee par le framework
$DelaiSecondes = 90              # temps maximum d'attente de l'application apres le demarrage
# ===========================================================================================

$Projet = $PSScriptRoot
if (-not $Projet) { $Projet = (Get-Location).Path }

function Etape($t)     { Write-Host ''; Write-Host "==> $t" -ForegroundColor Cyan }
function Ok($t)        { Write-Host "    OK  $t" -ForegroundColor Green }
function Attention($t) { Write-Host "    !!  $t" -ForegroundColor Yellow }

function Montrer-Logs {
    $dossierLogs = Join-Path $TomcatDir 'logs'
    $dernier = Get-ChildItem -Path $dossierLogs -Filter 'catalina*.log' -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($dernier) {
        Write-Host ''
        Write-Host "--- fin du journal de Tomcat : $($dernier.FullName)" -ForegroundColor DarkGray
        Get-Content -LiteralPath $dernier.FullName -Tail 25 | ForEach-Object { Write-Host "    $_" -ForegroundColor DarkGray }
        Write-Host '---' -ForegroundColor DarkGray
    }
}

function Echec($message, [switch]$AvecLogs) {
    Write-Host ''
    Write-Host "ECHEC : $message" -ForegroundColor Red
    if ($AvecLogs) { Montrer-Logs }
    exit 1
}

# ---------------------------------------------------------------- 1. verifications
Etape 'Verification de la configuration'
if (-not (Test-Path -LiteralPath (Join-Path $Projet 'pom.xml'))) {
    Echec "pom.xml introuvable dans $Projet : place ce script a la racine du projet."
}
if ($NomApp -notmatch '^[A-Za-z0-9._-]+$') {
    Echec "NomApp '$NomApp' invalide : lettres, chiffres, point, tiret et underscore seulement."
}
$webapps = Join-Path $TomcatDir 'webapps'
if (-not (Test-Path -LiteralPath $webapps)) {
    Echec "Dossier webapps introuvable : $webapps (verifie la variable TomcatDir en haut du script)."
}
# droits d'ecriture : Program Files est protege, il faut PowerShell en administrateur
try {
    $essai = Join-Path $webapps ('.essai-ecriture-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType File -Path $essai -ErrorAction Stop | Out-Null
    Remove-Item -LiteralPath $essai -Force
} catch {
    Echec "Impossible d'ecrire dans $webapps. Relance PowerShell en ADMINISTRATEUR (clic droit > Executer en tant qu'administrateur)."
}
Ok "Tomcat : $TomcatDir"
Ok "Application : /$NomApp   (port $Port)"

# ---------------------------------------------------------------- 2. construction
if (-not $SansBuild) {
    Etape 'Construction du projet avec Maven'
    if (Get-Command mvn -ErrorAction SilentlyContinue) {
        $mvn = 'mvn'
    } elseif (Test-Path -LiteralPath (Join-Path $Projet 'mvnw.cmd')) {
        $mvn = Join-Path $Projet 'mvnw.cmd'
    } else {
        Echec "Maven introuvable (ni 'mvn' dans le PATH, ni mvnw.cmd dans le projet)."
    }

    # version de Java reellement utilisee par Maven (pas forcement celle de la commande java)
    $info = (& $mvn -v | Out-String)
    if ($info -match 'Java version:\s*(\d+)(?:\.(\d+))?') {
        $majeure = [int]$Matches[1]
        if ($majeure -eq 1) { $majeure = [int]$Matches[2] }
        if ($majeure -lt $JavaMini) {
            Echec ("Maven utilise Java $majeure, il faut Java $JavaMini ou plus. " +
                   "Verifie JAVA_HOME (valeur actuelle : '$env:JAVA_HOME') : il doit pointer vers un JDK $JavaMini+.")
        }
        Ok "Maven utilise Java $majeure"
    } else {
        Attention 'Version de Java de Maven non detectee : on continue.'
    }

    Push-Location $Projet
    try { & $mvn clean package; $code = $LASTEXITCODE } finally { Pop-Location }
    if ($code -ne 0) { Echec "Maven a echoue (code $code). Lis les erreurs affichees plus haut." }
}

$war = Get-ChildItem -Path (Join-Path $Projet 'target') -Filter '*.war' -ErrorAction SilentlyContinue |
    Sort-Object LastWriteTime -Descending | Select-Object -First 1
if (-not $war) {
    Echec "Aucun fichier .war dans $(Join-Path $Projet 'target'). Le pom.xml doit avoir <packaging>war</packaging>."
}
Ok ("War : {0} ({1:N0} octets)" -f $war.Name, $war.Length)

# ---------------------------------------------------------------- 3. arret du service
$svc = $null
if (-not $SansService -and $Service) {
    $svc = Get-Service -Name $Service -ErrorAction SilentlyContinue
    if (-not $svc) {
        Attention "Service '$Service' introuvable : il ne sera ni arrete ni demarre (corrige la variable Service, ou utilise -SansService)."
    }
}
if ($svc -and $svc.Status -ne 'Stopped') {
    Etape "Arret de Tomcat (service $Service)"
    try {
        Stop-Service -Name $Service -ErrorAction Stop
        $svc.WaitForStatus('Stopped', [TimeSpan]::FromSeconds(60))
    } catch {
        Echec "Impossible d'arreter le service $Service : $($_.Exception.Message)"
    }
    Ok 'Tomcat arrete'
}

# ---------------------------------------------------------------- 4. nettoyage de l'ancienne version
Etape "Nettoyage de l'ancienne version"
$aSupprimer = @(
    (Join-Path $webapps "$NomApp.war"),
    (Join-Path $webapps $NomApp),
    (Join-Path $TomcatDir "work\Catalina\localhost\$NomApp")
)
$rien = $true
foreach ($chemin in $aSupprimer) {
    if (Test-Path -LiteralPath $chemin) {
        Remove-Item -LiteralPath $chemin -Recurse -Force
        Ok "supprime : $chemin"
        $rien = $false
    }
}
if ($rien) { Ok 'rien a supprimer (premier deploiement)' }

# ---------------------------------------------------------------- 5. copie
Etape 'Copie du nouveau .war dans webapps'
Copy-Item -LiteralPath $war.FullName -Destination (Join-Path $webapps "$NomApp.war") -Force
Ok "copie : $(Join-Path $webapps "$NomApp.war")"

# ---------------------------------------------------------------- 6. demarrage
if ($svc) {
    Etape "Demarrage de Tomcat (service $Service)"
    try {
        Start-Service -Name $Service -ErrorAction Stop
        $svc.WaitForStatus('Running', [TimeSpan]::FromSeconds(60))
    } catch {
        Echec "Impossible de demarrer le service $Service : $($_.Exception.Message)" -AvecLogs
    }
    Ok 'Tomcat demarre'
}

if ($NomApp -eq 'ROOT') { $url = "http://localhost:$Port/$PageTest" } else { $url = "http://localhost:$Port/$NomApp/$PageTest" }
Etape "Attente de l'application : $url"
$debut = Get-Date
$code = 0
while (((Get-Date) - $debut).TotalSeconds -lt $DelaiSecondes) {
    try {
        $reponse = Invoke-WebRequest -Uri $url -UseBasicParsing -MaximumRedirection 0 -TimeoutSec 5
        $code = [int]$reponse.StatusCode
    } catch {
        $resp = $_.Exception.Response
        if ($resp) { $code = [int]$resp.StatusCode } else { $code = 0 }
    }
    # 0 = Tomcat ne repond pas encore, 404 = application pas encore deployee (ou echec de son demarrage)
    if ($code -ne 0 -and $code -ne 404) { break }
    Write-Host '.' -NoNewline
    Start-Sleep -Seconds 2
}
Write-Host ''

if ($code -eq 0 -or $code -eq 404) {
    Echec ("L'application ne repond pas sur $url apres $DelaiSecondes s (derniere reponse : " + $(if ($code -eq 0) { 'aucune' } else { 'HTTP 404' }) + ").`n" +
           "    Causes frequentes : controller-package oublie ou faux dans web.xml, Tomcat lance avec une Java trop ancienne, mauvais port.") -AvecLogs
}
if ($code -ge 500) {
    Attention "L'application est deployee mais la page de test renvoie une erreur HTTP $code."
    Montrer-Logs
} else {
    Ok "Application disponible (HTTP $code)"
}

# ---------------------------------------------------------------- 7. navigateur
if (-not $SansNavigateur) { Start-Process $url }
Write-Host ''
Write-Host "TERMINE : $url" -ForegroundColor Green
