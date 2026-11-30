# CeasaTestes

Para rodar todos os testes na ordem, utilizar o arquivo lista_de_testes.json

`.\test_consolidado.ps1 -EXEC C:\Users\gabriel.moraes\AppData\Roaming\repo\MSVCCeasaCampinas\out\build\MSVC_Release\bin\ceasahelper.exe -lista_json_file .\lista_de_testes.json`

Para rodar apenas um teste ou um subconjunto dos testes, copiar o arquivo lista_de_testes.json como por exemplo testes_locais.json e rodar

testes_locais.json:
~~~
{
  "lista": [
    "recibo_de_ferias",
    "pdc_parseexcel_PB"
  ]
}
~~~
E rodar passando esse arquivo:

`.\test_consolidado.ps1 -EXEC C:\Users\gabriel.moraes\AppData\Roaming\repo\MSVCCeasaCampinas\out\build\MSVC_Release\bin\ceasahelper.exe -lista_json_file .\testes_locais.json`