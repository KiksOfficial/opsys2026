# $nr: küsimuse number
# $param: mis parameetriga tegemist (võimalikult lühidalt)
# $sisu: väljastatav sisu
function valjasta{
	param ($nr, $param, $sisu)
	$fail = ".\marcus_kikerpill.out.txt"
	$aeg = Get-Date -Format "HH:mm:ss.fff"
	if($sisu -eq $null){
		$rida = "$nr.	$aeg	${param}:	NULL"
		Write-Output $rida ""
		$rida | Out-File -FilePath $fail -Append
		"" | Out-File -FilePath $fail -Append
	}elseif($sisu.GetType().Name -eq "Object[]"){
		$rida = "$nr.	$aeg	${param}:"
		Write-Output $rida $sisu ""
		$rida | Out-File -FilePath $fail -Append
		$sisu | Out-File -FilePath $fail -Append
		"" | Out-File -FilePath $fail -Append
	}
	else{
		$rida = "$nr.	$aeg	${param}:	$sisu"
		Write-Output $rida ""
		$rida | Out-File -FilePath $fail -Append
		"" | Out-File -FilePath $fail -Append
	}
}


$aegA = Get-Date
Valjasta 0 "ALGUS" ("Aeg: "+(Get-Date -Format "dddd MM/dd/yyyy HH:mm K")+" Teostaja: Marcus")

# Küsib arvuti nime, PowerShelli versiooni ja Windowsi operatsioonisüsteemi nimetuse.
$masina_nimi = hostname
$powershell_ver = $PSVersionTable.PSVersion
$win_ver = (Get-CimInstance Win32_OperatingSystem).Caption
$p1_sisu = "Masin: $masina_nimi | PS: $powershell_ver | Windows: $win_ver"

# Kogub aktiivsete võrgukaartide IP-aadressid, alamvõrgumaskid, lüüsid, DHCP oleku ja MAC-aadressid.
$vorgu_info = Get-CimInstance Win32_NetworkAdapterConfiguration -Filter "IPEnabled = True" | Select-Object Description,
        @{Name="IPAddress"; Expression={ $_.IPAddress -join ", " }},
        @{Name="SubnetMask"; Expression={ $_.IPSubnet -join ", " }},
        @{Name="DefaultGateway"; Expression={ $_.DefaultIPGateway -join ", " }},
        DHCPEnabled,
        MACAddress | Format-List

# Salvestab arvuti üldised riistvaraandmed, et sealt füüsilise mälu mahtu lugeda.
$comp_sys = Get-CimInstance Win32_ComputerSystem

# Salvestab esimese protsessori objekti, et selle täpne mudelinimi kätte saada.
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1

# Teisendab füüsilise mälu mahu baitidest gigabaitideks ja ümardab kahe komakohani.
$ram = [math]::Round($comp_sys.TotalPhysicalMemory / 1GB, 2)
$p3_sisu = "CPU: $($cpu.Name) | RAM: $ram GB"

# Küsib videokaardi nime, draiveri versiooni ja kuupäeva ning arvutab ekraani eraldusvõime.
$gpu = Get-CimInstance Win32_VideoController | Select-Object Name, DriverVersion, DriverDate,
	@{Name="Resolution"; Expression={ "$($_.CurrentHorizontalResolution)x$($_.CurrentVerticalResolution)" }} | Format-List

# Küsib süsteemi ühendatud füüsiliste ketaste andmed ja teisendab nende mahu gigabaitideks.
$kettad = Get-Disk | Select-Object Number, FriendlyName, PartitionStyle, @{Name="SizeGB"; Expression={ [math]::Round($_.Size / 1GB, 2) }} | Out-String

# Leiab C-ketta vaba ruumi gigabaitides ja ühendab selle füüsiliste ketaste nimekirjaga.
$c_vaba = [math]::Round((Get-CimInstance Win32_LogicalDisk -Filter "DeviceID = 'C:'").FreeSpace / 1GB, 2)
$p5_sisu = "C: vaba ruum: $c_vaba GB`n$($kettad.Trim())"

# Filtreerib välja PCI-siiniga seotud seadmete draiverid koos tootja ja versiooniga.
$pci = Get-CimInstance Win32_PnPSignedDriver | Where-Object { $_.DeviceID -like "PCI*" } | Select-Object Description, Manufacturer, DriverVersion | Format-List

# Küsib süsteemis olevate kasutajakontode nimed, kirjeldused ja aktiivsuse oleku.
$kasutajad = Get-CimInstance Win32_UserAccount | Select-Object Name, Description, LocalAccount, Disabled | Format-List

$protsesside_arv = (Get-Process).Count

# Filtreerib välja protsessid, millel käivitusaeg puudub, ning järjestab 10 kõige uuemat protsessi.
$viimased_protsessid = Get-Process | Where-Object { $null -ne $_.StartTime } | Sort-Object StartTime -Descending | Select-Object -First 10 ProcessName, Id, StartTime | Format-List

$kuupaev_aeg = Get-Date -Format "dd.MM.yyyy HH:mm:ss"

# Väljastab kõik kogutud süsteemiandmed järjekorras ekraanile ja tulemuste faili.
Valjasta 1 "Masin, PS ja Windows" $p1_sisu
Valjasta 2 "Vorgu konfiguratsioon" $vorgu_info
Valjasta 3 "CPU ja RAM" $p3_sisu
Valjasta 4 "GPU" $gpu
Valjasta 5 "Kettad" $p5_sisu
Valjasta 6 "PCI draiverid" $pci
Valjasta 7 "Kasutajad" $kasutajad
Valjasta 8 "Protsesside arv" $protsesside_arv
Valjasta 9 "10 viimast protsessi" $viimased_protsessid
Valjasta 10 "Kuupaev ja kellaaeg" $kuupaev_aeg

$ajakulu = [int]((Get-Date) - $aegA).TotalMilliseconds
Valjasta "*" "TEHTUD" "$ajakulu`n`n"