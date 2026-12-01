param (
    [Parameter(Mandatory=$true)]
    # Path completo do executável
    [string]$EXEC,
    # Path da lista de testes
	[string]$lista_json_file='.\lista_de_testes.json'
)


if(-Not(Test-Path -Path $EXEC -PathType Leaf)) {
	Write-Host "$EXEC is NOT a file"
	exit 1
}

$FOLDER_INPUT="$ENV:APPDATA\repo\CeasaTestes\inputdata"

$lista_obj=$(Get-Content $lista_json_file | ConvertFrom-Json)

$tmp = [System.IO.Path]::GetTempPath()
$output_name_dir = (New-Guid).ToString("N")
$FOLDER_OUTPUT=(Join-Path $tmp $output_name_dir)
$STREAM_OUTPUT=(Join-Path $FOLDER_OUTPUT output.txt)
New-Item -ItemType Directory -Path $FOLDER_OUTPUT

Write-Output "HELLO EXEC: $EXEC" >> $STREAM_OUTPUT
Write-Output "Executável: $EXEC" >> $STREAM_OUTPUT
Write-Output "OUTPUT:     $FOLDER_OUTPUT" >> $STREAM_OUTPUT

$old_location=(Get-Location).ToString()
Set-Location -Path $FOLDER_OUTPUT

& $EXEC >> $STREAM_OUTPUT

foreach($t in $lista_obj.lista) {
	Write-Host "=> $t"
	switch($t) {
		("calcular_somas") {
			& $EXEC --action calcular_somas --file "$(Join-Path $FOLDER_INPUT numeros.txt)" --MIN 10000.00 --MAX 12000 >> $STREAM_OUTPUT
		}
		("parse_txt") {
			(& $EXEC --GETTIMESTAMPFORFILECONST --action parse_txt --file "$(Join-Path $FOLDER_INPUT divisao_txt 2026-07 FOL.txt)") -replace $output_name_dir, "OUTPUT_COMMON_NAME" >> $STREAM_OUTPUT
		}
		("depositos_judiciais") {
			& "C:\Program Files\7-Zip\7z.exe" x "$(Join-Path $FOLDER_INPUT 2026_09_depositos_judiciais.7z)" >> $STREAM_OUTPUT
			(& $EXEC --GETTIMESTAMPFORFILECONST --action depositos_judiciais --directory "$(Join-Path $FOLDER_OUTPUT  2026_09_depositos_judiciais)") -replace $output_name_dir, "OUTPUT_COMMON_NAME" >> $STREAM_OUTPUT
		}
		("recibo_de_ferias") {
			& "C:\Program Files\7-Zip\7z.exe" x "$(Join-Path $FOLDER_INPUT RECIBOS_DE_FERIAS.7z)" >> $STREAM_OUTPUT
			(& $EXEC --GETTIMESTAMPFORFILECONST --action recibo_de_ferias --directory "$(Join-Path $FOLDER_OUTPUT RECIBOS_DE_FERIAS)") -replace $output_name_dir, "OUTPUT_COMMON_NAME" >> $STREAM_OUTPUT
		}
		("folha_de_pagamento") {
			& $EXEC  --GETTIMESTAMPFORFILECONST --action folha_de_pagamento `
			--file "$(Join-Path $FOLDER_INPUT folha "FOLHA MATRIZ setembro 2026.pdf")" `
			--file "$(Join-Path $FOLDER_INPUT folha "FOLHA FILIAL setembro 2026.pdf")" `
			--periodo 30092026 >> $STREAM_OUTPUT
		}
		("mapa") {
			& $EXEC --action mapa `
			--file "$(Join-Path $FOLDER_INPUT mapa "Base Conciliação áéíóú 1000 outubro 2026.xlsx")" `
			--file "$(Join-Path $FOLDER_INPUT mapa "Balancete Resumo áéíóú 1000 outubro 10 2026.xlsx")" `
			--mes 10 `
			--ano 2026 `
			--filial 1000 >> $STREAM_OUTPUT
		}
		("renomeia_danfes") {
			& "C:\Program Files\7-Zip\7z.exe" x "$(Join-Path $FOLDER_INPUT notasDANFE.7z)" >> $STREAM_OUTPUT
			& $EXEC --action renomeia_danfes --directory "$(Join-Path $FOLDER_OUTPUT notasDANFE)" >> $STREAM_OUTPUT
		}
		("carimbo") {
			& $EXEC --action carimbo --file "$(Join-Path $FOLDER_INPUT carimbo "CARIMBO PA.xlsx")" >> $STREAM_OUTPUT
		}
		("provisoes") {
			& "C:\Program Files\7-Zip\7z.exe" x "$(Join-Path $FOLDER_INPUT provisoes.7z)" >> $STREAM_OUTPUT
			& $EXEC --GETTIMESTAMPFORFILECONST --action provisoes --directory provisoes --ano 2026 --mes 9	>> $STREAM_OUTPUT
			(& $EXEC --GETTIMESTAMPFORFILECONST --action provisoes  --output estudo --directory provisoes) -replace $output_name_dir, "OUTPUT_COMMON_NAME" >> $STREAM_OUTPUT
		}
		("pdc_parseexcel_PA") {
			& $EXEC --GETTIMESTAMPFORFILECONST --action pdc --pdcvenue PA --pdcaction PARSE_EXCEL --file "$(Join-Path $FOLDER_INPUT PDC "Prestação Contas Alim. Escolar - Out 26.xlsx")" >> $STREAM_OUTPUT
		}
		("pdc_parseexcel_PB") {
			& $EXEC --GETTIMESTAMPFORFILECONST --action pdc --pdcvenue PB --pdcaction PARSE_EXCEL --file "$(Join-Path $FOLDER_INPUT PDC PDCHELPER_BANCO_DE_ALIMENTOS.xlsx)" >> $STREAM_OUTPUT
		}
	}
}

Set-Location -Path $old_location

start $FOLDER_OUTPUT
