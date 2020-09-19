From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 16:23:42 +0000
Message-ID: <89731.c695328052@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695328052
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an example?

I remember I experienced this when I wanted to make `pdfsam-basic` switch from version 11 to 14, but that's irrelevant for this PR.

>

So the remaining work to be done is to test the packages in this list: ?
```
ccemux
cfr
charles
charles3
checkstyle
clojure-lsp
clooj
confluent-platform
coursier
davmail
dex2jar
ditaa
ec2_api_tools
emem
epubcheck
ergo
exhibitor
flexibee
flink
flink_1_5
flyway
frostwire
frostwire-bin
ganttproject-bin
geoipjava
gitAndTools.subgit
gogui
graylog
gremlin-console
groove
groovy
h2
haxePackages.hxjava
hsqldb
html5validator
hydraAntLogger
imagej
ipscan
jabref
jadx
jameica
jbake
jbidwatcher
jd-gui
jdiskreport
jdk
jdk8
jflex
jicofo
jing (trang)
jitsi-videobridge
jmeter
jnetmap
jre8
jruby
jugglinglab
jython
keycloak
kotlin
ktlint
languagetool
leiningen
leo3-bin
liquibase
logisim
logstash
logstash6-oss
logstash7
logstash7-oss
lumo
ma1sd
macse
martyr
marvin
metabase
metals
micronaut
mill
mindustry
mindustry-server
minecraft
minecraft-server
mkgmap
msgviewer
mucommander
munin
mxisd
nailgun
netlogo
nexus
omegat
opa
open-ecard
openapi-generator-cli
openapi-generator-cli-unstable
openfire
opengrok
openjump
papermc
picard-tools
picolisp
plantuml
plm
prometheus-jmx-httpserver
python27Packages.databricks-connect
python27Packages.sphinxcontrib_plantuml
python37Packages.databricks-connect
python37Packages.sphinxcontrib_plantuml
python38Packages.databricks-connect
python38Packages.sphinxcontrib_plantuml
quantomatic
rascal
riemann
saxon
saxon-he
saxonb
saxonb_9_1
sbt
sbt-extras
sbt-with-scala-native
scala_2_10
scala_2_11
scalafmt
schemaspy
selendroid
selenium-server-standalone
seyren
shattered-pixel-dungeon
smc
snpeff
soapui
solr
spring
spring-boot (spring-boot-cli)
squirrel-sql
sshoogr
stm32cubemx
storm
subsonic
swagger-codegen
swingsane
swt
tabula
tessera
tomcat-native
tomcat_connectors
tuxguitar
tvbrowser-bin
umlet
varscan
vassal
vimPlugins.vim-grammarous
visualvm
vue
weka
workcraft
xmind
xmloscopy
yed
youtrack
yuicompressor
zgrviewer
zipkin
zxing
```
