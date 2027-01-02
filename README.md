# allratestoday

R client for the [AllRatesToday](https://allratestoday.com) exchange rate API: official rates from central banks, tax offices and customs authorities, plus mid-market rates. Results come back as data frames.

## Install

```r
# install.packages("remotes")
remotes::install_github("AllRates-Today/allratestoday-r")
```

## Set your key

[Create a free API key](https://allratestoday.com/register) and store it in `.Renviron`:

```
ALLRATESTODAY_API_KEY=your_key
```

## Use

```r
library(allratestoday)

# One pair from the European Central Bank's table
art_rate("USD", "EUR")

# A whole table, from any covered institution
art_table("ecb")
art_sources()

# A daily series (paid plans)
art_history("ecb", "EUR", "USD", from = "2026-01-01")

# The current mid-market rate
art_market_rate("USD", "EUR")
```

Every official rate carries the date its institution gave to it, so a result can be cited later. `derived` is `TRUE` when a pair was computed from other rates in the same table.

The [list of institutions](https://allratestoday.com/central-bank-rates-api/institutions/) shows each source's code and currencies.

## Central bank codes

Use these codes wherever a central bank is asked for. Each bank name links to its page with the current official rates, the history and a CSV and Excel download.

<details>
<summary>All 141 central banks</summary>

| Code | Central bank | Country | Currency |
|---|---|---|---|
| `dab` | [Da Afghanistan Bank](https://allratestoday.com/central-bank-rates-api/dab/) | Afghanistan | AFN |
| `boa` | [Bank of Albania](https://allratestoday.com/central-bank-rates-api/boa/) | Albania | ALL |
| `bda` | [Bank of Algeria](https://allratestoday.com/central-bank-rates-api/bda/) | Algeria | DZD |
| `bna` | [National Bank of Angola](https://allratestoday.com/central-bank-rates-api/bna/) | Angola | AOA |
| `bcra` | [Central Bank of Argentina](https://allratestoday.com/central-bank-rates-api/bcra/) | Argentina | ARS |
| `cba` | [Central Bank of Armenia](https://allratestoday.com/central-bank-rates-api/cba/) | Armenia | AMD |
| `rba` | [Reserve Bank of Australia](https://allratestoday.com/central-bank-rates-api/rba/) | Australia | AUD |
| `cbar` | [Central Bank of Azerbaijan](https://allratestoday.com/central-bank-rates-api/cbar/) | Azerbaijan | AZN |
| `cbob` | [Central Bank of The Bahamas](https://allratestoday.com/central-bank-rates-api/cbob/) | Bahamas | BSD |
| `cbb` | [Central Bank of Bahrain](https://allratestoday.com/central-bank-rates-api/cbb/) | Bahrain | BHD |
| `bb` | [Bangladesh Bank](https://allratestoday.com/central-bank-rates-api/bb/) | Bangladesh | BDT |
| `cbbd` | [Central Bank of Barbados](https://allratestoday.com/central-bank-rates-api/cbbd/) | Barbados | BBD |
| `nbrb` | [National Bank of the Republic of Belarus](https://allratestoday.com/central-bank-rates-api/nbrb/) | Belarus | BYN |
| `cbbz` | [Central Bank of Belize](https://allratestoday.com/central-bank-rates-api/cbbz/) | Belize | BZD |
| `rma` | [Royal Monetary Authority of Bhutan](https://allratestoday.com/central-bank-rates-api/rma/) | Bhutan | BTN |
| `bcbol` | [Banco Central de Bolivia](https://allratestoday.com/central-bank-rates-api/bcbol/) | Bolivia | BOB |
| `cbbh` | [Central Bank of Bosnia and Herzegovina](https://allratestoday.com/central-bank-rates-api/cbbh/) | Bosnia and Herzegovina | BAM |
| `bob` | [Bank of Botswana](https://allratestoday.com/central-bank-rates-api/bob/) | Botswana | BWP |
| `bcb` | [Banco Central do Brasil (PTAX)](https://allratestoday.com/central-bank-rates-api/bcb/) | Brazil | BRL |
| `bnb` | [Bulgarian National Bank](https://allratestoday.com/central-bank-rates-api/bnb/) | Bulgaria | EUR |
| `brb` | [Banque de la République du Burundi](https://allratestoday.com/central-bank-rates-api/brb/) | Burundi | BIF |
| `bcvcv` | [Banco de Cabo Verde](https://allratestoday.com/central-bank-rates-api/bcvcv/) | Cabo Verde | CVE |
| `nbc` | [National Bank of Cambodia](https://allratestoday.com/central-bank-rates-api/nbc/) | Cambodia | KHR |
| `boc` | [Bank of Canada](https://allratestoday.com/central-bank-rates-api/boc/) | Canada | CAD |
| `beac` | [Bank of Central African States (BEAC)](https://allratestoday.com/central-bank-rates-api/beac/) | Central Africa (CEMAC) | XAF |
| `bcch` | [Central Bank of Chile](https://allratestoday.com/central-bank-rates-api/bcch/) | Chile | CLP |
| `pboc` | [People's Bank of China (CFETS)](https://allratestoday.com/central-bank-rates-api/pboc/) | China | CNY |
| `safe` | [State Administration of Foreign Exchange (SAFE)](https://allratestoday.com/central-bank-rates-api/safe/) | China | USD |
| `sfc` | [Superintendencia Financiera de Colombia (TRM)](https://allratestoday.com/central-bank-rates-api/sfc/) | Colombia | COP |
| `bccr` | [Banco Central de Costa Rica](https://allratestoday.com/central-bank-rates-api/bccr/) | Costa Rica | CRC |
| `bccu` | [Banco Central de Cuba](https://allratestoday.com/central-bank-rates-api/bccu/) | Cuba | CUP |
| `cnb` | [Czech National Bank](https://allratestoday.com/central-bank-rates-api/cnb/) | Czech Republic | CZK |
| `bcc` | [Banque Centrale du Congo](https://allratestoday.com/central-bank-rates-api/bcc/) | DR Congo | CDF |
| `dnb` | [Danmarks Nationalbank](https://allratestoday.com/central-bank-rates-api/dnb/) | Denmark | DKK |
| `bcrd` | [Banco Central de la República Dominicana](https://allratestoday.com/central-bank-rates-api/bcrd/) | Dominican Republic | DOP |
| `eccb` | [Eastern Caribbean Central Bank](https://allratestoday.com/central-bank-rates-api/eccb/) | Eastern Caribbean | XCD |
| `cbe` | [Central Bank of Egypt](https://allratestoday.com/central-bank-rates-api/cbe/) | Egypt | EGP |
| `nbe` | [National Bank of Ethiopia](https://allratestoday.com/central-bank-rates-api/nbe/) | Ethiopia | ETB |
| `ecb` | [European Central Bank](https://allratestoday.com/central-bank-rates-api/ecb/) | Eurozone | EUR |
| `rbf` | [Reserve Bank of Fiji](https://allratestoday.com/central-bank-rates-api/rbf/) | Fiji | FJD |
| `cbg` | [Central Bank of The Gambia](https://allratestoday.com/central-bank-rates-api/cbg/) | Gambia | GMD |
| `nbg` | [National Bank of Georgia](https://allratestoday.com/central-bank-rates-api/nbg/) | Georgia | GEL |
| `bundesbank` | [Deutsche Bundesbank](https://allratestoday.com/central-bank-rates-api/bundesbank/) | Germany | EUR |
| `bog` | [Bank of Ghana](https://allratestoday.com/central-bank-rates-api/bog/) | Ghana | GHS |
| `banguat` | [Banco de Guatemala](https://allratestoday.com/central-bank-rates-api/banguat/) | Guatemala | GTQ |
| `bcrg` | [Banque Centrale de la République de Guinée](https://allratestoday.com/central-bank-rates-api/bcrg/) | Guinea | GNF |
| `bogy` | [Bank of Guyana](https://allratestoday.com/central-bank-rates-api/bogy/) | Guyana | GYD |
| `brh` | [Banque de la République d'Haïti](https://allratestoday.com/central-bank-rates-api/brh/) | Haiti | HTG |
| `bch` | [Banco Central de Honduras](https://allratestoday.com/central-bank-rates-api/bch/) | Honduras | HNL |
| `hkma` | [Hong Kong Monetary Authority](https://allratestoday.com/central-bank-rates-api/hkma/) | Hong Kong | HKD |
| `mnb` | [Magyar Nemzeti Bank](https://allratestoday.com/central-bank-rates-api/mnb/) | Hungary | HUF |
| `cbi` | [Central Bank of Iceland](https://allratestoday.com/central-bank-rates-api/cbi/) | Iceland | ISK |
| `rbi` | [Reserve Bank of India](https://allratestoday.com/central-bank-rates-api/rbi/) | India | INR |
| `bi` | [Bank Indonesia](https://allratestoday.com/central-bank-rates-api/bi/) | Indonesia | IDR |
| `imf` | [International Monetary Fund](https://allratestoday.com/central-bank-rates-api/imf/) | International | USD |
| `bis` | [Bank for International Settlements](https://allratestoday.com/central-bank-rates-api/bis/) | International | USD |
| `unore` | [UN Operational Rates of Exchange](https://allratestoday.com/central-bank-rates-api/unore/) | International | USD |
| `cbir` | [Central Bank of Iran](https://allratestoday.com/central-bank-rates-api/cbir/) | Iran | IRR |
| `cbiq` | [Central Bank of Iraq](https://allratestoday.com/central-bank-rates-api/cbiq/) | Iraq | IQD |
| `boi` | [Bank of Israel](https://allratestoday.com/central-bank-rates-api/boi/) | Israel | ILS |
| `bdi` | [Banca d'Italia](https://allratestoday.com/central-bank-rates-api/bdi/) | Italy | EUR |
| `bojm` | [Bank of Jamaica](https://allratestoday.com/central-bank-rates-api/bojm/) | Jamaica | JMD |
| `boj` | [Bank of Japan](https://allratestoday.com/central-bank-rates-api/boj/) | Japan | JPY |
| `cbj` | [Central Bank of Jordan](https://allratestoday.com/central-bank-rates-api/cbj/) | Jordan | JOD |
| `nbk` | [National Bank of Kazakhstan](https://allratestoday.com/central-bank-rates-api/nbk/) | Kazakhstan | KZT |
| `cbke` | [Central Bank of Kenya](https://allratestoday.com/central-bank-rates-api/cbke/) | Kenya | KES |
| `cbk` | [Central Bank of Kuwait](https://allratestoday.com/central-bank-rates-api/cbk/) | Kuwait | KWD |
| `nbkr` | [National Bank of the Kyrgyz Republic](https://allratestoday.com/central-bank-rates-api/nbkr/) | Kyrgyzstan | KGS |
| `bol` | [Bank of the Lao PDR](https://allratestoday.com/central-bank-rates-api/bol/) | Laos | LAK |
| `bdl` | [Banque du Liban](https://allratestoday.com/central-bank-rates-api/bdl/) | Lebanon | LBP |
| `cblr` | [Central Bank of Liberia](https://allratestoday.com/central-bank-rates-api/cblr/) | Liberia | LRD |
| `cbl` | [Central Bank of Libya](https://allratestoday.com/central-bank-rates-api/cbl/) | Libya | LYD |
| `lb` | [Bank of Lithuania](https://allratestoday.com/central-bank-rates-api/lb/) | Lithuania | EUR |
| `amcm` | [Monetary Authority of Macao](https://allratestoday.com/central-bank-rates-api/amcm/) | Macao | MOP |
| `bfm` | [Central Bank of Madagascar (BFM)](https://allratestoday.com/central-bank-rates-api/bfm/) | Madagascar | MGA |
| `rbm` | [Reserve Bank of Malawi](https://allratestoday.com/central-bank-rates-api/rbm/) | Malawi | MWK |
| `bnm` | [Bank Negara Malaysia](https://allratestoday.com/central-bank-rates-api/bnm/) | Malaysia | MYR |
| `mma` | [Maldives Monetary Authority](https://allratestoday.com/central-bank-rates-api/mma/) | Maldives | MVR |
| `bcm` | [Banque Centrale de Mauritanie](https://allratestoday.com/central-bank-rates-api/bcm/) | Mauritania | MRU |
| `bmu` | [Bank of Mauritius](https://allratestoday.com/central-bank-rates-api/bmu/) | Mauritius | MUR |
| `banxico` | [Banco de México](https://allratestoday.com/central-bank-rates-api/banxico/) | Mexico | MXN |
| `nbm` | [National Bank of Moldova](https://allratestoday.com/central-bank-rates-api/nbm/) | Moldova | MDL |
| `bom` | [Bank of Mongolia](https://allratestoday.com/central-bank-rates-api/bom/) | Mongolia | MNT |
| `bam` | [Bank Al-Maghrib](https://allratestoday.com/central-bank-rates-api/bam/) | Morocco | MAD |
| `bdm` | [Banco de Moçambique](https://allratestoday.com/central-bank-rates-api/bdm/) | Mozambique | MZN |
| `cbm` | [Central Bank of Myanmar](https://allratestoday.com/central-bank-rates-api/cbm/) | Myanmar | MMK |
| `bon` | [Bank of Namibia](https://allratestoday.com/central-bank-rates-api/bon/) | Namibia | NAD |
| `nrb` | [Nepal Rastra Bank](https://allratestoday.com/central-bank-rates-api/nrb/) | Nepal | NPR |
| `rbnz` | [Reserve Bank of New Zealand](https://allratestoday.com/central-bank-rates-api/rbnz/) | New Zealand | NZD |
| `bcn` | [Banco Central de Nicaragua](https://allratestoday.com/central-bank-rates-api/bcn/) | Nicaragua | NIO |
| `cbn` | [Central Bank of Nigeria](https://allratestoday.com/central-bank-rates-api/cbn/) | Nigeria | NGN |
| `nbrm` | [National Bank of North Macedonia](https://allratestoday.com/central-bank-rates-api/nbrm/) | North Macedonia | MKD |
| `norges` | [Norges Bank](https://allratestoday.com/central-bank-rates-api/norges/) | Norway | NOK |
| `cbo` | [Central Bank of Oman](https://allratestoday.com/central-bank-rates-api/cbo/) | Oman | OMR |
| `sbp` | [State Bank of Pakistan](https://allratestoday.com/central-bank-rates-api/sbp/) | Pakistan | PKR |
| `pma` | [Palestine Monetary Authority](https://allratestoday.com/central-bank-rates-api/pma/) | Palestine | ILS |
| `bcp` | [Banco Central del Paraguay](https://allratestoday.com/central-bank-rates-api/bcp/) | Paraguay | PYG |
| `bcrp` | [Central Reserve Bank of Peru](https://allratestoday.com/central-bank-rates-api/bcrp/) | Peru | PEN |
| `bsp` | [Bangko Sentral ng Pilipinas](https://allratestoday.com/central-bank-rates-api/bsp/) | Philippines | PHP |
| `nbp` | [Narodowy Bank Polski](https://allratestoday.com/central-bank-rates-api/nbp/) | Poland | PLN |
| `qcb` | [Qatar Central Bank](https://allratestoday.com/central-bank-rates-api/qcb/) | Qatar | QAR |
| `bnr` | [National Bank of Romania](https://allratestoday.com/central-bank-rates-api/bnr/) | Romania | RON |
| `cbr` | [Bank of Russia](https://allratestoday.com/central-bank-rates-api/cbr/) | Russia | RUB |
| `bnrw` | [National Bank of Rwanda](https://allratestoday.com/central-bank-rates-api/bnrw/) | Rwanda | RWF |
| `cbsws` | [Central Bank of Samoa](https://allratestoday.com/central-bank-rates-api/cbsws/) | Samoa | WST |
| `sama` | [Saudi Central Bank (SAMA)](https://allratestoday.com/central-bank-rates-api/sama/) | Saudi Arabia | SAR |
| `nbs` | [National Bank of Serbia](https://allratestoday.com/central-bank-rates-api/nbs/) | Serbia | RSD |
| `cbsc` | [Central Bank of Seychelles](https://allratestoday.com/central-bank-rates-api/cbsc/) | Seychelles | SCR |
| `bsl` | [Bank of Sierra Leone](https://allratestoday.com/central-bank-rates-api/bsl/) | Sierra Leone | SLE |
| `mas` | [Monetary Authority of Singapore](https://allratestoday.com/central-bank-rates-api/mas/) | Singapore | SGD |
| `cbsi` | [Central Bank of Solomon Islands](https://allratestoday.com/central-bank-rates-api/cbsi/) | Solomon Islands | SBD |
| `sarb` | [South African Reserve Bank](https://allratestoday.com/central-bank-rates-api/sarb/) | South Africa | ZAR |
| `bok` | [Bank of Korea](https://allratestoday.com/central-bank-rates-api/bok/) | South Korea | KRW |
| `bde` | [Banco de España](https://allratestoday.com/central-bank-rates-api/bde/) | Spain | EUR |
| `cbsl` | [Central Bank of Sri Lanka](https://allratestoday.com/central-bank-rates-api/cbsl/) | Sri Lanka | LKR |
| `cbvs` | [Central Bank of Suriname](https://allratestoday.com/central-bank-rates-api/cbvs/) | Suriname | SRD |
| `riksbank` | [Sveriges Riksbank](https://allratestoday.com/central-bank-rates-api/riksbank/) | Sweden | SEK |
| `snb` | [Swiss National Bank](https://allratestoday.com/central-bank-rates-api/snb/) | Switzerland | CHF |
| `bcstp` | [Banco Central de São Tomé e Príncipe](https://allratestoday.com/central-bank-rates-api/bcstp/) | São Tomé and Príncipe | STN |
| `cbc` | [Central Bank of the Republic of China (Taiwan)](https://allratestoday.com/central-bank-rates-api/cbc/) | Taiwan | TWD |
| `nbt` | [National Bank of Tajikistan](https://allratestoday.com/central-bank-rates-api/nbt/) | Tajikistan | TJS |
| `botz` | [Bank of Tanzania](https://allratestoday.com/central-bank-rates-api/botz/) | Tanzania | TZS |
| `bot` | [Bank of Thailand](https://allratestoday.com/central-bank-rates-api/bot/) | Thailand | THB |
| `nrbt` | [National Reserve Bank of Tonga](https://allratestoday.com/central-bank-rates-api/nrbt/) | Tonga | TOP |
| `cbtt` | [Central Bank of Trinidad and Tobago](https://allratestoday.com/central-bank-rates-api/cbtt/) | Trinidad and Tobago | TTD |
| `bct` | [Central Bank of Tunisia](https://allratestoday.com/central-bank-rates-api/bct/) | Tunisia | TND |
| `cbt` | [Central Bank of Turkmenistan](https://allratestoday.com/central-bank-rates-api/cbt/) | Turkmenistan | TMT |
| `tcmb` | [Central Bank of Türkiye](https://allratestoday.com/central-bank-rates-api/tcmb/) | Türkiye | TRY |
| `bou` | [Bank of Uganda](https://allratestoday.com/central-bank-rates-api/bou/) | Uganda | UGX |
| `nbu` | [National Bank of Ukraine](https://allratestoday.com/central-bank-rates-api/nbu/) | Ukraine | UAH |
| `cbuae` | [Central Bank of the UAE](https://allratestoday.com/central-bank-rates-api/cbuae/) | United Arab Emirates | AED |
| `boe` | [Bank of England](https://allratestoday.com/central-bank-rates-api/boe/) | United Kingdom | GBP |
| `fed` | [US Federal Reserve (H.10)](https://allratestoday.com/central-bank-rates-api/fed/) | United States | USD |
| `bcu` | [Central Bank of Uruguay](https://allratestoday.com/central-bank-rates-api/bcu/) | Uruguay | UYU |
| `cbu` | [Central Bank of Uzbekistan](https://allratestoday.com/central-bank-rates-api/cbu/) | Uzbekistan | UZS |
| `rbv` | [Reserve Bank of Vanuatu](https://allratestoday.com/central-bank-rates-api/rbv/) | Vanuatu | VUV |
| `bcv` | [Central Bank of Venezuela](https://allratestoday.com/central-bank-rates-api/bcv/) | Venezuela | VES |
| `sbv` | [State Bank of Vietnam](https://allratestoday.com/central-bank-rates-api/sbv/) | Vietnam | VND |
| `bceao` | [Central Bank of West African States (BCEAO)](https://allratestoday.com/central-bank-rates-api/bceao/) | West Africa (WAEMU) | XOF |
| `boz` | [Bank of Zambia](https://allratestoday.com/central-bank-rates-api/boz/) | Zambia | ZMW |
| `rbz` | [Reserve Bank of Zimbabwe](https://allratestoday.com/central-bank-rates-api/rbz/) | Zimbabwe | ZWG |

</details>

## Licence

MIT

<sub>AllRatesToday is a trading name of ALLRATESTODAY LIMITED, registered in England and Wales, company number 17660007.</sub>
