From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Sat, 24 Oct 2020 20:57:54 +0000
Message-ID: <97479.c716054168@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-716054168
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Evals report

*Report built at 2020-10-24 20:55:13 UTC*

Built for evals:

  * [1621470](https://hydra.nixos.org/eval/1621470)

 * * *

### i686-linux

 * 77 issues
Failure table
<table>
<thead><tr>
<th>job</th>
<th>status</th>
</tr></thead>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/129060755'>nixos.closures.gnome3.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/129060755/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/129060755/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/129060755/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/129060755/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/129060755/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/129060755/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952255'>nixos.tests.agda.i686-linux</a>`

- **=> Failed** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128952255/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128952255/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952255/nixlog/3/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952688'>nixos.tests.beanstalkd.i686-linux</a>`

- **=> Failed** `beanstalkd-1.12`
 <a href='https://hydra.nixos.org/build/128952688/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128952688/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952688/nixlog/3/tail'>tail</a>
- **=> Cached failure** `beanstalkd-1.12`
 <a href='https://hydra.nixos.org/build/127650889'>build 127650889</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952831'>nixos.tests.blockbook-frontend.i686-linux</a>`

- **=> Failed** `rocksdb-6.10.2`
 <a href='https://hydra.nixos.org/build/128952831/nixlog/8'>log</a>, <a href='https://hydra.nixos.org/build/128952831/nixlog/8/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952831/nixlog/8/tail'>tail</a>
- **=> Cached failure** `rocksdb-6.10.2`
 <a href='https://hydra.nixos.org/build/127653619'>build 127653619</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951840'>nixos.tests.clickhouse.i686-linux</a>`

- **=> Failed** `clickhouse-20.5.2.7`
 <a href='https://hydra.nixos.org/build/128951840/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951840/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951840/nixlog/2/tail'>tail</a>
- **=> Cached failure** `clickhouse-20.5.2.7`
 <a href='https://hydra.nixos.org/build/128917964'>build 128917964</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951899'>nixos.tests.convos.i686-linux</a>`

- **=> Failed** `perl5.32.0-Unicode-UTF8-0.62`
 <a href='https://hydra.nixos.org/build/128951899/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128951899/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951899/nixlog/3/tail'>tail</a>
- **=> Cached failure** `perl5.32.0-Unicode-UTF8-0.62`
 <a href='https://hydra.nixos.org/build/128029140'>build 128029140</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951813'>nixos.tests.ejabberd.i686-linux</a>`

- **=> Failed** `ejabberd-20.03`
 <a href='https://hydra.nixos.org/build/128951813/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128951813/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951813/nixlog/3/tail'>tail</a>
- **=> Cached failure** `ejabberd-20.03`
 <a href='https://hydra.nixos.org/build/128922620'>build 128922620</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952617'>nixos.tests.enlightenment.i686-linux</a>`

- **=> Failed** `python3.8-python-efl-1.24.0`
 <a href='https://hydra.nixos.org/build/128952617/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952617/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952617/nixlog/2/tail'>tail</a>
- **=> Cached failure** `python3.8-python-efl-1.24.0`
 <a href='https://hydra.nixos.org/build/128914958'>build 128914958</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951975'>nixos.tests.gnome3-xorg.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128951975/nixlog/16'>log</a>, <a href='https://hydra.nixos.org/build/128951975/nixlog/16/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951975/nixlog/16/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128951975/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951975/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951975/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951682'>nixos.tests.gnome3.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128951682/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951682/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951682/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128951682/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951682/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951682/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951576'>nixos.tests.grocy.i686-linux</a>`

- **=> Failed** `php-calendar-7.3.23`
 <a href='https://hydra.nixos.org/build/128951576/nixlog/14'>log</a>, <a href='https://hydra.nixos.org/build/128951576/nixlog/14/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951576/nixlog/14/tail'>tail</a>
- **=> Cached failure** `php-calendar-7.3.23`
 <a href='https://hydra.nixos.org/build/128917501'>build 128917501</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951673'>nixos.tests.hocker-fetchdocker.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128951673/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951673/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951673/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128951673/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951673/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951673/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952164'>nixos.tests.home-assistant.i686-linux</a>`

- **=> Failed** `python3.8-pycognito-0.1.3`
 <a href='https://hydra.nixos.org/build/128952164/nixlog/4'>log</a>, <a href='https://hydra.nixos.org/build/128952164/nixlog/4/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952164/nixlog/4/tail'>tail</a>
- **=> Cached failure** `python3.8-pycognito-0.1.3`
 <a href='https://hydra.nixos.org/build/127627055'>build 127627055</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952489'>nixos.tests.hydra-db-migration.mig.i686-linux</a>`

- **=> Failed** `hydra-2020-10-20`
 <a href='https://hydra.nixos.org/build/128952489/nixlog/5'>log</a>, <a href='https://hydra.nixos.org/build/128952489/nixlog/5/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952489/nixlog/5/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952350'>build 128952350</a>
- **=> Cached failure** `hydra-2020-10-20`
 <a href='https://hydra.nixos.org/build/128918054'>build 128918054</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952350'>nixos.tests.hydra.hydra-unstable.i686-linux</a>`

- **=> Failed** `hydra-2020-10-20`
 <a href='https://hydra.nixos.org/build/128952350/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952350/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952350/nixlog/2/tail'>tail</a>
- **=> Cached failure** `hydra-2020-10-20`
 <a href='https://hydra.nixos.org/build/128918054'>build 128918054</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951523'>nixos.tests.installed-tests.fwupd.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128951523/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128951523/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951523/nixlog/3/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128951523/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951523/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951523/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/129060669'>nixos.tests.installer.simpleUefiGrub.i686-linux</a>`

- **=> Failed** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/129060669/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/129060669/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/129060669/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952708'>build 128952708</a>
- **=> Cached failure** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128922656'>build 128922656</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/129060647'>nixos.tests.installer.simpleUefiGrubSpecialisation.i686-linux</a>`

- **=> Failed** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/129060647/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/129060647/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/129060647/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952708'>build 128952708</a>
- **=> Cached failure** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128922656'>build 128922656</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/129060633'>nixos.tests.installer.simpleUefiSystemdBoot.i686-linux</a>`

- **=> Failed** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/129060633/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/129060633/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/129060633/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952708'>build 128952708</a>
- **=> Cached failure** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128922656'>build 128922656</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952317'>nixos.tests.loki.i686-linux</a>`

- **=> Failed** `grafana-loki-1.6.1`
 <a href='https://hydra.nixos.org/build/128952317/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952317/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952317/nixlog/2/tail'>tail</a>
- **=> Cached failure** `grafana-loki-1.6.1`
 <a href='https://hydra.nixos.org/build/128365258'>build 128365258</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952039'>nixos.tests.mxisd.i686-linux</a>`

- **=> Failed** `gradle-6.6`
 <a href='https://hydra.nixos.org/build/128952039/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952039/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952039/nixlog/2/tail'>tail</a>
- **=> Cached failure** `gradle-6.6`
 <a href='https://hydra.nixos.org/build/128916113'>build 128916113</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952150'>nixos.tests.prometheus.i686-linux</a>`

- **=> Failed** `prometheus-2.20.1`
 <a href='https://hydra.nixos.org/build/128952150/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952150/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952150/nixlog/2/tail'>tail</a>
- **=> Cached failure** `prometheus-2.20.1`
 <a href='https://hydra.nixos.org/build/128357155'>build 128357155</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952799'>nixos.tests.redmine.mysql.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128952799/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952799/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952799/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/127622121'>build 127622121</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952706'>nixos.tests.redmine.pgsql.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128952706/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952706/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952706/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/127622121'>build 127622121</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952340'>nixos.tests.rxe.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128952340/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952340/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952340/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128952340/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128952340/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952340/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952421'>nixos.tests.sanoid.i686-linux</a>`

- **=> Failed** `mbuffer-20200505`
 <a href='https://hydra.nixos.org/build/128952421/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952421/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952421/nixlog/2/tail'>tail</a>
- **=> Cached failure** `mbuffer-20200505`
 <a href='https://hydra.nixos.org/build/127640852'>build 127640852</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951782'>nixos.tests.slurm.i686-linux</a>`

- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128951782/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951782/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951782/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128951782/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951782/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951782/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951611'>nixos.tests.sogo.i686-linux</a>`

- **=> Failed** `sope-5.0.0`
 <a href='https://hydra.nixos.org/build/128951611/nixlog/4'>log</a>, <a href='https://hydra.nixos.org/build/128951611/nixlog/4/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951611/nixlog/4/tail'>tail</a>
- **=> Failed** `sope-5.0.0`

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952335'>nixos.tests.spacecookie.i686-linux</a>`

- **=> Failed** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128952335/nixlog/5'>log</a>, <a href='https://hydra.nixos.org/build/128952335/nixlog/5/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952335/nixlog/5/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951893'>build 128951893</a>
- **=> Cached failure** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/127623246'>build 127623246</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952897'>nixos.tests.systemd-boot.basic.i686-linux</a>`

- **=> Failed** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128952897/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952897/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952897/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952708'>build 128952708</a>
- **=> Cached failure** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128922656'>build 128922656</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952708'>nixos.tests.systemd-boot.fallback.i686-linux</a>`

- **=> Failed** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128952708/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128952708/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952708/nixlog/3/tail'>tail</a>
- **=> Cached failure** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128922656'>build 128922656</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951849'>nixos.tests.systemd-boot.update.i686-linux</a>`

- **=> Failed** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128951849/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128951849/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951849/nixlog/3/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952708'>build 128952708</a>
- **=> Cached failure** `OVMF-201911`
 <a href='https://hydra.nixos.org/build/128922656'>build 128922656</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952005'>nixos.tests.trickster.i686-linux</a>`

- **=> Failed** `prometheus-2.20.1`
 <a href='https://hydra.nixos.org/build/128952005/nixlog/7'>log</a>, <a href='https://hydra.nixos.org/build/128952005/nixlog/7/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952005/nixlog/7/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952150'>build 128952150</a>
- **=> Cached failure** `prometheus-2.20.1`
 <a href='https://hydra.nixos.org/build/128357155'>build 128357155</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952750'>nixos.tests.victoriametrics.i686-linux</a>`

- **=> Failed** `VictoriaMetrics-1.40.0`
 <a href='https://hydra.nixos.org/build/128952750/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952750/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952750/nixlog/2/tail'>tail</a>
- **=> Cached failure** `VictoriaMetrics-1.40.0`
 <a href='https://hydra.nixos.org/build/128356627'>build 128356627</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951893'>nixos.tests.xmonad.i686-linux</a>`

- **=> Failed** `aeson-1.4.7.1`
 <a href='https://hydra.nixos.org/build/128951893/nixlog/4'>log</a>, <a href='https://hydra.nixos.org/build/128951893/nixlog/4/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951893/nixlog/4/tail'>tail</a>
- **=> Failed** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/128951893/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128951893/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951893/nixlog/3/tail'>tail</a>
- **=> Cached failure** `SHA-1.6.4.4`
 <a href='https://hydra.nixos.org/build/127622121'>build 127622121</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952845'>nixos.tests.yabar.i686-linux</a>`

- **=> Failed** `yabar-unstable-2018-01-18`
 <a href='https://hydra.nixos.org/build/128952845/nixlog/4'>log</a>, <a href='https://hydra.nixos.org/build/128952845/nixlog/4/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952845/nixlog/4/tail'>tail</a>
- **=> Timed out** `noto-fonts-emoji-unstable-2020-08-20`
 <a href='https://hydra.nixos.org/build/128952845/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128952845/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952845/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952126'>build 128952126</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060646'>nixos.containerTarball.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952029'>nixos.tests.bazarr.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952080'>nixos.tests.certmgr.systemd.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952516'>nixos.tests.cjdns.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952200'>nixos.tests.fluentd.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952550'>nixos.tests.gocd-agent.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951533'>nixos.tests.hydra.hydra-migration.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060655'>nixos.tests.initrd-network-ssh.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952649'>nixos.tests.installed-tests.colord.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952922'>nixos.tests.installed-tests.gjs.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951697'>nixos.tests.installed-tests.xdg-desktop-portal.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952397'>nixos.tests.jitsi-meet.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951555'>nixos.tests.moinmoin.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951992'>nixos.tests.mysql.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952838'>nixos.tests.nfs4.simple.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951811'>nixos.tests.postgis.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952323'>nixos.tests.prosody.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952869'>nixos.tests.runInMachine.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952198'>nixos.tests.shattered-pixel-dungeon.i686-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128891654'>nixpkgs.trustedGrub-for-HP.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128893868'>nixpkgs.trustedGrub.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952909'>nixos.tests.installed-tests.flatpak.i686-linux</a>`
</td>
<td>Log limit exceeded</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952931'>nixos.tests.initrd-network-openvpn.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060702'>nixos.tests.installer.bcache.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060700'>nixos.tests.installer.btrfsSimple.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060665'>nixos.tests.installer.btrfsSubvolDefault.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060686'>nixos.tests.installer.btrfsSubvols.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060638'>nixos.tests.installer.encryptedFSWithKeyfile.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060667'>nixos.tests.installer.grub1.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060696'>nixos.tests.installer.luksroot-format1.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060747'>nixos.tests.installer.luksroot-format2.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060675'>nixos.tests.installer.luksroot.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060672'>nixos.tests.installer.lvm.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060733'>nixos.tests.installer.separateBoot.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060730'>nixos.tests.installer.separateBootFat.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060705'>nixos.tests.installer.simple.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060720'>nixos.tests.installer.simpleLabels.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060621'>nixos.tests.installer.simpleProvided.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060742'>nixos.tests.installer.simpleSpecialised.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060661'>nixos.tests.installer.swraid.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060640'>nixos.tests.installer.zfsroot.i686-linux</a>`
</td>
<td>Timed out</td>
</tr>
</table>

### x86_64-linux

 * 491 issues
Failure table
<table>
<thead><tr>
<th>job</th>
<th>status</th>
</tr></thead>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060676'>nixpkgs.metrics</a>`
</td>
<td>Cancelled</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127651506'>nixpkgs.python37Packages.google_cloud_pubsub.x86_64-linux</a>`
</td>
<td>Cancelled</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127623871'>nixpkgs.python38Packages.google_cloud_pubsub.x86_64-linux</a>`
</td>
<td>Cancelled</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951855'>nixos.tests.bcachefs.x86_64-linux</a>`

- **=> Cached failure** `bcachefs-tools-2020-04-04`
 <a href='https://hydra.nixos.org/build/128951855/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951855/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951855/nixlog/2/tail'>tail</a>
- **=> Cached failure** `bcachefs-tools-2020-04-04`
 <a href='https://hydra.nixos.org/build/127640098'>build 127640098</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952967'>nixos.tests.hocker-fetchdocker.x86_64-linux</a>`

- **=> Failed** `library_hello-world_latest-config.json`
 <a href='https://hydra.nixos.org/build/128952967/nixlog/10'>log</a>, <a href='https://hydra.nixos.org/build/128952967/nixlog/10/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952967/nixlog/10/tail'>tail</a>
- **=> Failed** `docker-layer-ca4f61b1923c10e9eb81228bd46bee1dfba02b9c7dac1844527a734752688ede.tar.gz`
 <a href='https://hydra.nixos.org/build/128952967/nixlog/9'>log</a>, <a href='https://hydra.nixos.org/build/128952967/nixlog/9/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952967/nixlog/9/tail'>tail</a>
- **=> Failed** `library_hello-world_latest-config.json`
- **=> Failed** `docker-layer-ca4f61b1923c10e9eb81228bd46bee1dfba02b9c7dac1844527a734752688ede.tar.gz`
- **=> Failed** `library_hello-world_latest-config.json`
- **=> Failed** `library_hello-world_latest-config.json`
- **=> Failed** `docker-layer-ca4f61b1923c10e9eb81228bd46bee1dfba02b9c7dac1844527a734752688ede.tar.gz`
- **=> Failed** `library_hello-world_latest-config.json`
- **=> Failed** `docker-layer-ca4f61b1923c10e9eb81228bd46bee1dfba02b9c7dac1844527a734752688ede.tar.gz`
- **=> Failed** `library_hello-world_latest-config.json`
 <a href='https://hydra.nixos.org/build/128923492'>build 128923492</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128915781'>nixpkgs.appleseed.x86_64-linux</a>`

- **=> Failed** `seexpr-2.11`
 <a href='https://hydra.nixos.org/build/128915781/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128915781/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128915781/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128918265'>build 128918265</a>
- **=> Failed** `seexpr-2.11`
 <a href='https://hydra.nixos.org/build/128918265'>build 128918265</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128920461'>nixpkgs.babashka.x86_64-linux</a>`

- **=> Failed** `jvmci-19.3-b05`
 <a href='https://hydra.nixos.org/build/128920461/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128920461/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128920461/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128917637'>build 128917637</a>
- **=> Failed** `jvmci-19.3-b05`
 <a href='https://hydra.nixos.org/build/128917637'>build 128917637</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128359446'>nixpkgs.cargo-download.x86_64-linux</a>`

- **=> Failed** `rust_url-1.6.0`
 <a href='https://hydra.nixos.org/build/128359446/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128359446/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128359446/nixlog/3/tail'>tail</a>
- **=> Cached failure** `rust_url-1.6.0`
 <a href='https://hydra.nixos.org/build/128176524'>build 128176524</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/127626391'>nixpkgs.check-esxi-hardware.x86_64-linux</a>`

- **=> Failed** `python2.7-pywbem-1.0.2`
 <a href='https://hydra.nixos.org/build/127626391/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/127626391/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/127626391/nixlog/3/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127635883'>build 127635883</a>
- **=> Failed** `python2.7-pywbem-1.0.2`
 <a href='https://hydra.nixos.org/build/127635883'>build 127635883</a>
- **=> Cached failure** `python2.7-pywbem-1.0.2`
 <a href='https://hydra.nixos.org/build/126611456'>build 126611456</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128922703'>nixpkgs.clj-kondo.x86_64-linux</a>`

- **=> Failed** `jvmci-19.3-b05`
 <a href='https://hydra.nixos.org/build/128922703/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128922703/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128922703/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128917637'>build 128917637</a>
- **=> Failed** `jvmci-19.3-b05`
 <a href='https://hydra.nixos.org/build/128917637'>build 128917637</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916476'>nixpkgs.dotnetPackages.FSharpAutoComplete.x86_64-linux</a>`

- **=> Failed** `FSharp.Compiler.Service-0.0.90`
 <a href='https://hydra.nixos.org/build/128916476/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916476/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916476/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128918967'>build 128918967</a>
- **=> Failed** `FSharp.Compiler.Service-0.0.90`
 <a href='https://hydra.nixos.org/build/128918967'>build 128918967</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128922709'>nixpkgs.dune-release.x86_64-linux</a>`

- **=> Failed** `ocaml4.10.0-tls-0.12.4`
 <a href='https://hydra.nixos.org/build/128922709/nixlog/4'>log</a>, <a href='https://hydra.nixos.org/build/128922709/nixlog/4/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128922709/nixlog/4/tail'>tail</a>, <a href='https://hydra.nixos.org/build/129062252'>build 129062252</a>
- **=> Cached failure** `ocaml4.10.0-mirage-crypto-pk-0.8.5`
 <a href='https://hydra.nixos.org/build/128922709/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128922709/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128922709/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127817212'>build 127817212</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/127878840'>nixpkgs.google-cloud-cpp.x86_64-linux</a>`

- **=> Failed** `googleapis-cpp-cmakefiles-0.1.5`
 <a href='https://hydra.nixos.org/build/127878840/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/127878840/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/127878840/nixlog/2/tail'>tail</a>
- **=> Cached failure** `googleapis-cpp-cmakefiles-0.1.5`
 <a href='https://hydra.nixos.org/build/127635518'>build 127635518</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128915641'>nixpkgs.graalvm8.x86_64-linux</a>`

- **=> Failed** `jvmci-19.3-b05`
 <a href='https://hydra.nixos.org/build/128915641/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128915641/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128915641/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128917637'>build 128917637</a>
- **=> Failed** `jvmci-19.3-b05`
 <a href='https://hydra.nixos.org/build/128917637'>build 128917637</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128917172'>nixpkgs.idrisPackages.pacman.x86_64-linux</a>`

- **=> Failed** `idris-sdl2-0.1.1`
 <a href='https://hydra.nixos.org/build/128917172/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128917172/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128917172/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128916594'>build 128916594</a>
- **=> Failed** `idris-sdl2-0.1.1`
 <a href='https://hydra.nixos.org/build/128916594'>build 128916594</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128917936'>nixpkgs.jackline.x86_64-linux</a>`

- **=> Failed** `ocaml4.08.1-x509-0.11.2`
 <a href='https://hydra.nixos.org/build/128917936/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128917936/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128917936/nixlog/2/tail'>tail</a>
- **=> Cached failure** `ocaml4.08.1-x509-0.11.2`
 <a href='https://hydra.nixos.org/build/128725590'>build 128725590</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952769'>nixpkgs.libsForQt512.akonadi-calendar.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952769/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952769/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952769/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `libkgapi-20.08.1`
 <a href='https://hydra.nixos.org/build/128952769/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128952769/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952769/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919989'>build 128919989</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951694'>nixpkgs.libsForQt512.akonadi-contacts.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951694/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951694/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951694/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951809'>nixpkgs.libsForQt512.akonadi-import-wizard.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951809/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951809/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951809/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `libkgapi-20.08.1`
 <a href='https://hydra.nixos.org/build/128951809/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951809/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951809/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919989'>build 128919989</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952234'>nixpkgs.libsForQt512.akonadi-mime.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952234/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952234/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952234/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952732'>nixpkgs.libsForQt512.akonadi-notes.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952732/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952732/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952732/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951905'>nixpkgs.libsForQt512.akonadi-search.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951905/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951905/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951905/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952519'>nixpkgs.libsForQt512.calendarsupport.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952519/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952519/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952519/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951684'>nixpkgs.libsForQt512.eventviews.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951684/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951684/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951684/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951651'>nixpkgs.libsForQt512.incidenceeditor.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951651/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951651/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951651/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952586'>nixpkgs.libsForQt512.kalarmcal.x86_64-linux</a>`

- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128952586/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952586/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952586/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>
- **=> Cached failure** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128914671'>nixpkgs.libsForQt512.kcalutils.x86_64-linux</a>`

- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128914671/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128914671/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128914671/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>
- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952661'>nixpkgs.libsForQt512.kdepim-addons.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952661/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952661/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952661/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `libkgapi-20.08.1`
 <a href='https://hydra.nixos.org/build/128952661/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128952661/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952661/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919989'>build 128919989</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951636'>nixpkgs.libsForQt512.kdepim-apps-libs.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951636/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951636/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951636/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128951636/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951636/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951636/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952496'>nixpkgs.libsForQt512.kdepim-runtime.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952496/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952496/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952496/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128922038'>nixpkgs.libsForQt512.kidentitymanagement.x86_64-linux</a>`

- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128922038/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128922038/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128922038/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>
- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916739'>nixpkgs.libsForQt512.kimap.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128916739/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916739/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916739/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128914901'>nixpkgs.libsForQt512.kitinerary.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914901/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128914901/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128914901/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916229'>nixpkgs.libsForQt512.kldap.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128916229/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916229/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916229/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952320'>nixpkgs.libsForQt512.kmail-account-wizard.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952320/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952320/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952320/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `libkgapi-20.08.1`
 <a href='https://hydra.nixos.org/build/128952320/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128952320/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952320/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919989'>build 128919989</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952913'>nixpkgs.libsForQt512.kmailtransport.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952913/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952913/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952913/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `libkgapi-20.08.1`
 <a href='https://hydra.nixos.org/build/128952913/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128952913/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952913/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919989'>build 128919989</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128918049'>nixpkgs.libsForQt512.kmbox.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128918049/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128918049/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128918049/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916177'>nixpkgs.libsForQt512.ksmtp.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128916177/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916177/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916177/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128923330'>nixpkgs.libsForQt512.ktnef.x86_64-linux</a>`

- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128923330/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128923330/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128923330/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>
- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952933'>nixpkgs.libsForQt512.libgravatar.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952933/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952933/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952933/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951644'>nixpkgs.libsForQt512.libkdepim.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951644/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951644/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951644/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916346'>nixpkgs.libsForQt512.libkleo.x86_64-linux</a>`

- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128916346/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916346/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916346/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>
- **=> Failed** `kpimtextedit-20.08.1`
 <a href='https://hydra.nixos.org/build/128914632'>build 128914632</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951526'>nixpkgs.libsForQt512.libksieve.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951526/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951526/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951526/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `libkgapi-20.08.1`
 <a href='https://hydra.nixos.org/build/128951526/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951526/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951526/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919989'>build 128919989</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952396'>nixpkgs.libsForQt512.mailcommon.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952396/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952396/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952396/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `libkgapi-20.08.1`
 <a href='https://hydra.nixos.org/build/128952396/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128952396/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952396/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919989'>build 128919989</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952144'>nixpkgs.libsForQt512.mailimporter.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952144/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952144/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952144/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952015'>nixpkgs.libsForQt512.messagelib.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952015/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952015/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952015/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951668'>nixpkgs.libsForQt512.pim-sieve-editor.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128951668/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951668/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951668/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `libkgapi-20.08.1`
 <a href='https://hydra.nixos.org/build/128951668/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951668/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951668/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919989'>build 128919989</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952567'>nixpkgs.libsForQt512.pimcommon.x86_64-linux</a>`

- **=> Failed** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128952567/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952567/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952567/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>
- **=> Cached failure** `kmime-20.08.1`
 <a href='https://hydra.nixos.org/build/128914862'>build 128914862</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128918243'>nixpkgs.ostinato.x86_64-linux</a>`

- **=> Failed** `ostinato.desktop`
 <a href='https://hydra.nixos.org/build/128918243/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128918243/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128918243/nixlog/3/tail'>tail</a>
- **=> Cached failure** `ostinato.desktop`
 <a href='https://hydra.nixos.org/build/127623269'>build 127623269</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128019642'>nixpkgs.perl530Packages.MathPlanePath.x86_64-linux</a>`

- **=> Failed** `perl5.30.3-Math-BigInt-Lite-0.19`
 <a href='https://hydra.nixos.org/build/128019642/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128019642/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128019642/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128023819'>build 128023819</a>
- **=> Cached failure** `perl5.30.3-Math-BigInt-Lite-0.19`
 <a href='https://hydra.nixos.org/build/127926604'>build 127926604</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/127635756'>nixpkgs.petrinizer.x86_64-linux</a>`

- **=> Failed** `sbv-7.13`
 <a href='https://hydra.nixos.org/build/127635756/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/127635756/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/127635756/nixlog/3/tail'>tail</a>
- **=> Failed** `sbv-7.13`
- **=> Cached failure** `sbv-7.13`
 <a href='https://hydra.nixos.org/build/126668384'>build 126668384</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128921591'>nixpkgs.python27Packages.appleseed.x86_64-linux</a>`

- **=> Failed** `seexpr-2.11`
 <a href='https://hydra.nixos.org/build/128921591/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128921591/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128921591/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128918265'>build 128918265</a>
- **=> Failed** `seexpr-2.11`
 <a href='https://hydra.nixos.org/build/128918265'>build 128918265</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128358817'>nixpkgs.python27Packages.cntk.x86_64-linux</a>`

- **=> Failed** `CNTK-2.7`
 <a href='https://hydra.nixos.org/build/128358817/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128358817/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128358817/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128358147'>build 128358147</a>
- **=> Failed** `CNTK-2.7`
 <a href='https://hydra.nixos.org/build/128358147'>build 128358147</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128920567'>nixpkgs.python27Packages.foundationdb60.x86_64-linux</a>`

- **=> Failed** `foundationdb-6.0.18`
 <a href='https://hydra.nixos.org/build/128920567/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128920567/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128920567/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128923029'>build 128923029</a>
- **=> Failed** `foundationdb-6.0.18`
 <a href='https://hydra.nixos.org/build/128923029'>build 128923029</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128892995'>nixpkgs.python27Packages.ledgerblue.x86_64-linux</a>`

- **=> Failed** `python2.7-ECPy-1.2.3`
 <a href='https://hydra.nixos.org/build/128892995/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128892995/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128892995/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127637630'>build 127637630</a>
- **=> Cached failure** `python2.7-ECPy-1.2.3`
 <a href='https://hydra.nixos.org/build/127637630'>build 127637630</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/127644874'>nixpkgs.python27Packages.pytest-services.x86_64-linux</a>`

- **=> Failed** `python2.7-zc.lockfile-2.0`
 <a href='https://hydra.nixos.org/build/127644874/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/127644874/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/127644874/nixlog/3/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127649620'>build 127649620</a>
- **=> Failed** `python2.7-zc.lockfile-2.0`
 <a href='https://hydra.nixos.org/build/127649620'>build 127649620</a>
- **=> Cached failure** `python2.7-zc.lockfile-2.0`
 <a href='https://hydra.nixos.org/build/126604128'>build 126604128</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/127627117'>nixpkgs.python37Packages.JayDeBeApi.x86_64-linux</a>`

- **=> Failed** `python3.7-JPype1-1.0.2`
 <a href='https://hydra.nixos.org/build/127627117/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/127627117/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/127627117/nixlog/3/tail'>tail</a>, <a href='https://hydra.nixos.org/build/127626969'>build 127626969</a>
- **=> Failed** `python3.7-JPype1-1.0.2`
 <a href='https://hydra.nixos.org/build/127626969'>build 127626969</a>
- **=> Cached failure** `python3.7-JPype1-1.0.2`
 <a href='https://hydra.nixos.org/build/126655760'>build 126655760</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128890712'>nixpkgs.python37Packages.Nikola.x86_64-linux</a>`

- **=> Failed** `python3.7-piexif-1.1.3`
 <a href='https://hydra.nixos.org/build/128890712/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128890712/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128890712/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128891974'>build 128891974</a>
- **=> Failed** `python3.7-piexif-1.1.3`
 <a href='https://hydra.nixos.org/build/128891974'>build 128891974</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916515'>nixpkgs.python37Packages.foundationdb60.x86_64-linux</a>`

- **=> Failed** `foundationdb-6.0.18`
 <a href='https://hydra.nixos.org/build/128916515/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916515/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916515/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128923029'>build 128923029</a>
- **=> Failed** `foundationdb-6.0.18`
 <a href='https://hydra.nixos.org/build/128923029'>build 128923029</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916419'>nixpkgs.python37Packages.scikit-tda.x86_64-linux</a>`

- **=> Failed** `python3.7-umap-learn-0.3.10`
 <a href='https://hydra.nixos.org/build/128916419/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916419/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916419/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128892090'>build 128892090</a>
- **=> Failed** `python3.7-umap-learn-0.3.10`
 <a href='https://hydra.nixos.org/build/128892090'>build 128892090</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128918270'>nixpkgs.python37Packages.skein.x86_64-linux</a>`

- **=> Failed** `skein-0.8.0-maven-repo`
 <a href='https://hydra.nixos.org/build/128918270/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128918270/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128918270/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128919065'>build 128919065</a>
- **=> Cached failure** `skein-0.8.0-maven-repo`
 <a href='https://hydra.nixos.org/build/127634361'>build 127634361</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128891472'>nixpkgs.python38Packages.Nikola.x86_64-linux</a>`

- **=> Failed** `python3.8-piexif-1.1.3`
 <a href='https://hydra.nixos.org/build/128891472/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128891472/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128891472/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128898108'>build 128898108</a>
- **=> Failed** `python3.8-piexif-1.1.3`
 <a href='https://hydra.nixos.org/build/128898108'>build 128898108</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128919000'>nixpkgs.python38Packages.foundationdb60.x86_64-linux</a>`

- **=> Failed** `foundationdb-6.0.18`
 <a href='https://hydra.nixos.org/build/128919000/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128919000/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128919000/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128923029'>build 128923029</a>
- **=> Failed** `foundationdb-6.0.18`
 <a href='https://hydra.nixos.org/build/128923029'>build 128923029</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916270'>nixpkgs.python38Packages.pyside.x86_64-linux</a>`

- **=> Failed** `python3.8-pyside-shiboken-1.2.4`
 <a href='https://hydra.nixos.org/build/128916270/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916270/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916270/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128917529'>build 128917529</a>
- **=> Failed** `python3.8-pyside-shiboken-1.2.4`
 <a href='https://hydra.nixos.org/build/128917529'>build 128917529</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916457'>nixpkgs.python38Packages.pysideTools.x86_64-linux</a>`

- **=> Failed** `python3.8-pyside-shiboken-1.2.4`
 <a href='https://hydra.nixos.org/build/128916457/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916457/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916457/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128917529'>build 128917529</a>
- **=> Failed** `python3.8-pyside-shiboken-1.2.4`
 <a href='https://hydra.nixos.org/build/128917529'>build 128917529</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128921189'>nixpkgs.python38Packages.scikit-tda.x86_64-linux</a>`

- **=> Failed** `python3.8-umap-learn-0.3.10`
 <a href='https://hydra.nixos.org/build/128921189/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128921189/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128921189/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128895516'>build 128895516</a>
- **=> Cached failure** `python3.8-umap-learn-0.3.10`
 <a href='https://hydra.nixos.org/build/128895516'>build 128895516</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128919065'>nixpkgs.python38Packages.skein.x86_64-linux</a>`

- **=> Failed** `skein-0.8.0-maven-repo`
 <a href='https://hydra.nixos.org/build/128919065/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128919065/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128919065/nixlog/2/tail'>tail</a>
- **=> Cached failure** `skein-0.8.0-maven-repo`
 <a href='https://hydra.nixos.org/build/127634361'>build 127634361</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128362999'>nixpkgs.qmk_firmware.x86_64-linux</a>`

- **=> Failed** `arm-none-eabihf-stage-static-gcc-debug-9.3.0`
 <a href='https://hydra.nixos.org/build/128362999/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128362999/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128362999/nixlog/2/tail'>tail</a>
- **=> Cached failure** `arm-none-eabihf-stage-static-gcc-debug-9.3.0`
 <a href='https://hydra.nixos.org/build/127621410'>build 127621410</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128922866'>nixpkgs.rubyPackages.gtk2.x86_64-linux</a>`

- **=> Failed** `ruby2.6.6-pango-3.4.1`
 <a href='https://hydra.nixos.org/build/128922866/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128922866/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128922866/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128922831'>build 128922831</a>
- **=> Failed** `ruby2.6.6-pango-3.4.1`
 <a href='https://hydra.nixos.org/build/128922831'>build 128922831</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128917778'>nixpkgs.rubyPackages_2_5.gtk2.x86_64-linux</a>`

- **=> Failed** `ruby2.5.8-pango-3.4.1`
 <a href='https://hydra.nixos.org/build/128917778/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128917778/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128917778/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128916316'>build 128916316</a>
- **=> Failed** `ruby2.5.8-pango-3.4.1`
 <a href='https://hydra.nixos.org/build/128916316'>build 128916316</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128917349'>nixpkgs.rubyPackages_2_6.gtk2.x86_64-linux</a>`

- **=> Failed** `ruby2.6.6-pango-3.4.1`
 <a href='https://hydra.nixos.org/build/128917349/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128917349/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128917349/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128922831'>build 128922831</a>
- **=> Failed** `ruby2.6.6-pango-3.4.1`
 <a href='https://hydra.nixos.org/build/128922831'>build 128922831</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916275'>nixpkgs.rubyPackages_2_7.gtk2.x86_64-linux</a>`

- **=> Failed** `ruby2.7.1-pango-3.4.1`
 <a href='https://hydra.nixos.org/build/128916275/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916275/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916275/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128916045'>build 128916045</a>
- **=> Failed** `ruby2.7.1-pango-3.4.1`
 <a href='https://hydra.nixos.org/build/128916045'>build 128916045</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128916867'>nixpkgs.sage.x86_64-linux</a>`

- **=> Failed** `sage-tests-8.9`
 <a href='https://hydra.nixos.org/build/128916867/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128916867/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128916867/nixlog/2/tail'>tail</a>
- **=> Failed** `sage-tests-8.9`
 <a href='https://hydra.nixos.org/build/128922780'>build 128922780</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128922780'>nixpkgs.sageWithDoc.x86_64-linux</a>`

- **=> Failed** `sage-tests-8.9`
 <a href='https://hydra.nixos.org/build/128922780/nixlog/11'>log</a>, <a href='https://hydra.nixos.org/build/128922780/nixlog/11/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128922780/nixlog/11/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128916867'>build 128916867</a>
- **=> Failed** `sage-tests-8.9`

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128918333'>nixpkgs.toggldesktop.x86_64-linux</a>`

- **=> Failed** `libtoggl-7.4.231`
 <a href='https://hydra.nixos.org/build/128918333/nixlog/6'>log</a>, <a href='https://hydra.nixos.org/build/128918333/nixlog/6/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128918333/nixlog/6/tail'>tail</a>
- **=> Failed** `libtoggl-7.4.231`

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952177'>nixos.tests.bitwarden.sqlite.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951988'>nixos.tests.certmgr.systemd.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951903'>nixos.tests.docker-edge.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951889'>nixos.tests.gocd-agent.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060699'>nixos.tests.initrd-network-ssh.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952430'>nixos.tests.installed-tests.gjs.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952908'>nixos.tests.installed-tests.xdg-desktop-portal.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952555'>nixos.tests.moinmoin.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952520'>nixos.tests.prosody.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951839'>nixos.tests.runInMachine.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952258'>nixos.tests.shadowsocks.v2ray-plugin</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952544'>nixos.tests.virtualbox.headless.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951591'>nixos.tests.virtualbox.net-hostonlyif.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951610'>nixos.tests.virtualbox.simple-cli.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951891'>nixos.tests.virtualbox.simple-gui.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952273'>nixos.tests.virtualbox.systemd-detect-virt.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128356628'>nixpkgs.Literate.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916789'>nixpkgs.amsn.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128919962'>nixpkgs.arora.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922070'>nixpkgs.avian.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127640098'>nixpkgs.bcachefs-tools.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917038'>nixpkgs.cedille.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128358147'>nixpkgs.cntk.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128359357'>nixpkgs.crystal_0_32.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127636046'>nixpkgs.darwin.libtapi.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921570'>nixpkgs.devilutionx.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128364137'>nixpkgs.dgsh.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918967'>nixpkgs.dotnetPackages.FSharpCompilerService.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918689'>nixpkgs.dsview.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916242'>nixpkgs.easyrpg-player.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128919597'>nixpkgs.faustlive.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127654371'>nixpkgs.folly.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128923029'>nixpkgs.foundationdb60.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916330'>nixpkgs.fritzing.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128923473'>nixpkgs.fusionInventory.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921763'>nixpkgs.gambatte.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916356'>nixpkgs.gencfsm.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922761'>nixpkgs.gnome3.iagno.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127640327'>nixpkgs.hpe-ltfs.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127651727'>nixpkgs.idrisPackages.data.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916594'>nixpkgs.idrisPackages.sdl2.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127631844'>nixpkgs.isso.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918033'>nixpkgs.joplin.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128920351'>nixpkgs.jucipp.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127644691'>nixpkgs.julia.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127625123'>nixpkgs.julia_1.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127642933'>nixpkgs.julia_10.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127652017'>nixpkgs.julia_13.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917637'>nixpkgs.jvmci8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922796'>nixpkgs.kupfer.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127638721'>nixpkgs.kythe.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917076'>nixpkgs.leo2.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128023540'>nixpkgs.libjson-rpc-cpp.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128923144'>nixpkgs.libretro.mame2016.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918885'>nixpkgs.libsForQt512.grantleetheme.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128914862'>nixpkgs.libsForQt512.kmime.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128914632'>nixpkgs.libsForQt512.kpimtextedit.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918247'>nixpkgs.libsForQt512.kpkpass.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128919989'>nixpkgs.libsForQt512.libkgapi.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915909'>nixpkgs.lincity_ng.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678364'>nixpkgs.linuxPackages-libre.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678632'>nixpkgs.linuxPackages-libre.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676752'>nixpkgs.linuxPackages-libre.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676308'>nixpkgs.linuxPackages-libre.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676720'>nixpkgs.linuxPackages-libre.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676696'>nixpkgs.linuxPackages-libre.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678784'>nixpkgs.linuxPackages.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677588'>nixpkgs.linuxPackages.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678780'>nixpkgs.linuxPackages.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677921'>nixpkgs.linuxPackages.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676574'>nixpkgs.linuxPackages.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678775'>nixpkgs.linuxPackages.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678389'>nixpkgs.linuxPackages_4_14.evdi.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676796'>nixpkgs.linuxPackages_4_14.tbs.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677312'>nixpkgs.linuxPackages_4_4.cryptodev.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678491'>nixpkgs.linuxPackages_4_4.tbs.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677633'>nixpkgs.linuxPackages_4_4.usbip.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677647'>nixpkgs.linuxPackages_4_4.v4l2loopback.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677191'>nixpkgs.linuxPackages_4_9.evdi.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676419'>nixpkgs.linuxPackages_4_9.tbs.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676240'>nixpkgs.linuxPackages_4_9.usbip.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677176'>nixpkgs.linuxPackages_5_4.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678413'>nixpkgs.linuxPackages_5_4.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676879'>nixpkgs.linuxPackages_5_4.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677867'>nixpkgs.linuxPackages_5_4.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677657'>nixpkgs.linuxPackages_5_4.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677551'>nixpkgs.linuxPackages_5_4.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676265'>nixpkgs.linuxPackages_5_8.anbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678538'>nixpkgs.linuxPackages_5_8.batman_adv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677467'>nixpkgs.linuxPackages_5_8.chipsec.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678611'>nixpkgs.linuxPackages_5_8.exfat-nofuse.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678705'>nixpkgs.linuxPackages_5_8.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676994'>nixpkgs.linuxPackages_5_8.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677336'>nixpkgs.linuxPackages_5_8.netatop.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677417'>nixpkgs.linuxPackages_5_8.nvidiabl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676766'>nixpkgs.linuxPackages_5_8.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676604'>nixpkgs.linuxPackages_5_8.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676822'>nixpkgs.linuxPackages_5_8.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677563'>nixpkgs.linuxPackages_5_8.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676714'>nixpkgs.linuxPackages_5_8.rtl88xxau-aircrack.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676817'>nixpkgs.linuxPackages_5_8.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678653'>nixpkgs.linuxPackages_5_9.anbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678325'>nixpkgs.linuxPackages_5_9.batman_adv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678604'>nixpkgs.linuxPackages_5_9.chipsec.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676629'>nixpkgs.linuxPackages_5_9.dpdk.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676821'>nixpkgs.linuxPackages_5_9.ena.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676877'>nixpkgs.linuxPackages_5_9.evdi.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677576'>nixpkgs.linuxPackages_5_9.exfat-nofuse.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677825'>nixpkgs.linuxPackages_5_9.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676654'>nixpkgs.linuxPackages_5_9.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678144'>nixpkgs.linuxPackages_5_9.netatop.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678595'>nixpkgs.linuxPackages_5_9.nvidiabl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676695'>nixpkgs.linuxPackages_5_9.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676341'>nixpkgs.linuxPackages_5_9.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676290'>nixpkgs.linuxPackages_5_9.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677514'>nixpkgs.linuxPackages_5_9.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676229'>nixpkgs.linuxPackages_5_9.rtl88xxau-aircrack.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678077'>nixpkgs.linuxPackages_5_9.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917246'>nixpkgs.linuxPackages_5_9.virtualbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915865'>nixpkgs.linuxPackages_5_9.virtualboxGuestAdditions.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676762'>nixpkgs.linuxPackages_5_9.zfs.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677160'>nixpkgs.linuxPackages_5_9.zfsStable.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677721'>nixpkgs.linuxPackages_hardened.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677375'>nixpkgs.linuxPackages_hardened.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677623'>nixpkgs.linuxPackages_hardened.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678783'>nixpkgs.linuxPackages_hardened.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677628'>nixpkgs.linuxPackages_hardened.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678700'>nixpkgs.linuxPackages_hardened.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676760'>nixpkgs.linuxPackages_hardened.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678158'>nixpkgs.linuxPackages_latest-libre.anbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678224'>nixpkgs.linuxPackages_latest-libre.batman_adv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677155'>nixpkgs.linuxPackages_latest-libre.chipsec.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678188'>nixpkgs.linuxPackages_latest-libre.exfat-nofuse.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678319'>nixpkgs.linuxPackages_latest-libre.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677997'>nixpkgs.linuxPackages_latest-libre.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676707'>nixpkgs.linuxPackages_latest-libre.netatop.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677572'>nixpkgs.linuxPackages_latest-libre.nvidiabl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676449'>nixpkgs.linuxPackages_latest-libre.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678131'>nixpkgs.linuxPackages_latest-libre.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676588'>nixpkgs.linuxPackages_latest-libre.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677175'>nixpkgs.linuxPackages_latest-libre.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677198'>nixpkgs.linuxPackages_latest-libre.rtl88xxau-aircrack.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677343'>nixpkgs.linuxPackages_latest-libre.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677476'>nixpkgs.linuxPackages_latest.anbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678472'>nixpkgs.linuxPackages_latest.batman_adv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676509'>nixpkgs.linuxPackages_latest.chipsec.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676878'>nixpkgs.linuxPackages_latest.exfat-nofuse.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678681'>nixpkgs.linuxPackages_latest.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678763'>nixpkgs.linuxPackages_latest.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676609'>nixpkgs.linuxPackages_latest.netatop.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677374'>nixpkgs.linuxPackages_latest.nvidiabl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676542'>nixpkgs.linuxPackages_latest.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677971'>nixpkgs.linuxPackages_latest.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677469'>nixpkgs.linuxPackages_latest.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678255'>nixpkgs.linuxPackages_latest.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678099'>nixpkgs.linuxPackages_latest.rtl88xxau-aircrack.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676634'>nixpkgs.linuxPackages_latest.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677585'>nixpkgs.linuxPackages_latest_hardened.anbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678324'>nixpkgs.linuxPackages_latest_hardened.batman_adv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678155'>nixpkgs.linuxPackages_latest_hardened.chipsec.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676750'>nixpkgs.linuxPackages_latest_hardened.exfat-nofuse.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677865'>nixpkgs.linuxPackages_latest_hardened.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678054'>nixpkgs.linuxPackages_latest_hardened.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677354'>nixpkgs.linuxPackages_latest_hardened.netatop.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678426'>nixpkgs.linuxPackages_latest_hardened.nvidiabl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678061'>nixpkgs.linuxPackages_latest_hardened.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676401'>nixpkgs.linuxPackages_latest_hardened.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678086'>nixpkgs.linuxPackages_latest_hardened.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676982'>nixpkgs.linuxPackages_latest_hardened.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676602'>nixpkgs.linuxPackages_latest_hardened.rtl88xxau-aircrack.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677240'>nixpkgs.linuxPackages_latest_hardened.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677441'>nixpkgs.linuxPackages_latest_xen_dom0.anbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676797'>nixpkgs.linuxPackages_latest_xen_dom0.batman_adv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678504'>nixpkgs.linuxPackages_latest_xen_dom0.chipsec.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677655'>nixpkgs.linuxPackages_latest_xen_dom0.exfat-nofuse.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678618'>nixpkgs.linuxPackages_latest_xen_dom0.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677174'>nixpkgs.linuxPackages_latest_xen_dom0.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678365'>nixpkgs.linuxPackages_latest_xen_dom0.netatop.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678363'>nixpkgs.linuxPackages_latest_xen_dom0.nvidiabl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676953'>nixpkgs.linuxPackages_latest_xen_dom0.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676667'>nixpkgs.linuxPackages_latest_xen_dom0.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676444'>nixpkgs.linuxPackages_latest_xen_dom0.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678338'>nixpkgs.linuxPackages_latest_xen_dom0.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678506'>nixpkgs.linuxPackages_latest_xen_dom0.rtl88xxau-aircrack.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677954'>nixpkgs.linuxPackages_latest_xen_dom0.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676855'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.anbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677379'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.batman_adv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676717'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.chipsec.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678017'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.exfat-nofuse.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678184'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677268'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678770'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.netatop.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676941'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.nvidiabl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678583'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678395'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676780'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678287'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677777'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.rtl88xxau-aircrack.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676462'>nixpkgs.linuxPackages_latest_xen_dom0_hardened.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127644049'>nixpkgs.linuxPackages_testing_bcachefs.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127630412'>nixpkgs.linuxPackages_testing_bcachefs.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127620431'>nixpkgs.linuxPackages_testing_bcachefs.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677258'>nixpkgs.linuxPackages_xen_dom0.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677536'>nixpkgs.linuxPackages_xen_dom0.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676937'>nixpkgs.linuxPackages_xen_dom0.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678546'>nixpkgs.linuxPackages_xen_dom0.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678320'>nixpkgs.linuxPackages_xen_dom0.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128678485'>nixpkgs.linuxPackages_xen_dom0.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676423'>nixpkgs.linuxPackages_xen_dom0_hardened.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677185'>nixpkgs.linuxPackages_xen_dom0_hardened.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676984'>nixpkgs.linuxPackages_xen_dom0_hardened.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676860'>nixpkgs.linuxPackages_xen_dom0_hardened.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677500'>nixpkgs.linuxPackages_xen_dom0_hardened.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128676908'>nixpkgs.linuxPackages_xen_dom0_hardened.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128677701'>nixpkgs.linuxPackages_xen_dom0_hardened.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127625286'>nixpkgs.linuxPackages_zen.anbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127646877'>nixpkgs.linuxPackages_zen.batman_adv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127619437'>nixpkgs.linuxPackages_zen.chipsec.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127635388'>nixpkgs.linuxPackages_zen.exfat-nofuse.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127648318'>nixpkgs.linuxPackages_zen.mxu11x0.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127651735'>nixpkgs.linuxPackages_zen.ndiswrapper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127625457'>nixpkgs.linuxPackages_zen.netatop.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127619805'>nixpkgs.linuxPackages_zen.nvidiabl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127621979'>nixpkgs.linuxPackages_zen.openafs_1_8.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127629789'>nixpkgs.linuxPackages_zen.r8168.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127649793'>nixpkgs.linuxPackages_zen.rtl8814au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127648461'>nixpkgs.linuxPackages_zen.rtl8821au.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127618347'>nixpkgs.linuxPackages_zen.rtl88xxau-aircrack.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127645184'>nixpkgs.linuxPackages_zen.rtlwifi_new.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916839'>nixpkgs.lprof.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916914'>nixpkgs.luxcorerender.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127651261'>nixpkgs.mtdutils.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060651'>nixpkgs.mumble_overlay.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921507'>nixpkgs.nagstamon.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921292'>nixpkgs.navit.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128363085'>nixpkgs.nym.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128914894'>nixpkgs.onscripter-en.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921861'>nixpkgs.patroni.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917733'>nixpkgs.pdftk-legacy.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128023819'>nixpkgs.perl530Packages.MathBigIntLite.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127856391'>nixpkgs.prospector.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128361706'>nixpkgs.public-inbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127627883'>nixpkgs.python27Packages.apprise.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127645714'>nixpkgs.python27Packages.cassandra-driver.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128655520'>nixpkgs.python27Packages.cma.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127651620'>nixpkgs.python27Packages.consonance.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127628823'>nixpkgs.python27Packages.dependency-injector.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127637630'>nixpkgs.python27Packages.ecpy.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127640145'>nixpkgs.python27Packages.flask_migrate.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127637011'>nixpkgs.python27Packages.gipc.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127624904'>nixpkgs.python27Packages.h3.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128893416'>nixpkgs.python27Packages.hmmlearn.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127630381'>nixpkgs.python27Packages.impacket.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127643181'>nixpkgs.python27Packages.jupytext.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921943'>nixpkgs.python27Packages.labelbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127624856'>nixpkgs.python27Packages.locustio.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127641182'>nixpkgs.python27Packages.markdownsuperscript.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127632495'>nixpkgs.python27Packages.msal-extensions.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127853436'>nixpkgs.python27Packages.mysqlclient.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127651638'>nixpkgs.python27Packages.nbconflux.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127641063'>nixpkgs.python27Packages.plaster-pastedeploy.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127632475'>nixpkgs.python27Packages.premailer.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127623054'>nixpkgs.python27Packages.pushover-complete.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127619121'>nixpkgs.python27Packages.python-axolotl.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921148'>nixpkgs.python27Packages.pythonmagick.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127635883'>nixpkgs.python27Packages.pywbem.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127635440'>nixpkgs.python27Packages.repoze_who.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127644789'>nixpkgs.python27Packages.robotframework-tools.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127649222'>nixpkgs.python27Packages.scikits-odes.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127625400'>nixpkgs.python27Packages.serpent.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127634161'>nixpkgs.python27Packages.shortuuid.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918849'>nixpkgs.python27Packages.showit.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127648680'>nixpkgs.python27Packages.sphinxcontrib-devhelp.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127653392'>nixpkgs.python27Packages.sphinxcontrib-openapi.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127624141'>nixpkgs.python27Packages.sqlalchemy_migrate.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127630330'>nixpkgs.python27Packages.sseclient.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127619933'>nixpkgs.python27Packages.tarman.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128013214'>nixpkgs.python27Packages.tasklib.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127643293'>nixpkgs.python27Packages.tifffile.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127638249'>nixpkgs.python27Packages.transaction.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127623253'>nixpkgs.python27Packages.update_checker.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127646505'>nixpkgs.python27Packages.vmprof.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127621384'>nixpkgs.python27Packages.web.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127648794'>nixpkgs.python27Packages.yattag.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916946'>nixpkgs.python27Packages.yt.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127649620'>nixpkgs.python27Packages.zc_lockfile.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127620218'>nixpkgs.python27Packages.zict.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127621577'>nixpkgs.python27Packages.zope_copy.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127626969'>nixpkgs.python37Packages.JPype1.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128710658'>nixpkgs.python37Packages.WSME.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127639875'>nixpkgs.python37Packages.agate-sql.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127621060'>nixpkgs.python37Packages.apprise.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127652815'>nixpkgs.python37Packages.avro-python3.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128897234'>nixpkgs.python37Packages.bayesian-optimization.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127642643'>nixpkgs.python37Packages.block-io.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921780'>nixpkgs.python37Packages.browser-cookie3.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127639284'>nixpkgs.python37Packages.cassandra-driver.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127651744'>nixpkgs.python37Packages.dependency-injector.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128891350'>nixpkgs.python37Packages.django-sampledatahelper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127646928'>nixpkgs.python37Packages.gipc.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917306'>nixpkgs.python37Packages.google_cloud_bigquery.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127634572'>nixpkgs.python37Packages.google_cloud_container.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127640996'>nixpkgs.python37Packages.google_cloud_kms.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127638684'>nixpkgs.python37Packages.google_cloud_spanner.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127625130'>nixpkgs.python37Packages.google_cloud_texttospeech.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127647103'>nixpkgs.python37Packages.google_cloud_translate.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127642002'>nixpkgs.python37Packages.google_cloud_websecurityscanner.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128919897'>nixpkgs.python37Packages.graph_nets.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127619307'>nixpkgs.python37Packages.h3.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128893491'>nixpkgs.python37Packages.hmmlearn.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127634055'>nixpkgs.python37Packages.hug.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128890751'>nixpkgs.python37Packages.imbalanced-learn.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127628884'>nixpkgs.python37Packages.iterm2.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127652374'>nixpkgs.python37Packages.jupytext.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918407'>nixpkgs.python37Packages.labelbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127625278'>nixpkgs.python37Packages.locustio.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127619406'>nixpkgs.python37Packages.markdownsuperscript.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128896529'>nixpkgs.python37Packages.mlrose.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921743'>nixpkgs.python37Packages.myfitnesspal.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921969'>nixpkgs.python37Packages.nixpkgs.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128914825'>nixpkgs.python37Packages.optuna.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127624625'>nixpkgs.python37Packages.pg8000.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128891974'>nixpkgs.python37Packages.piexif.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127650298'>nixpkgs.python37Packages.py-multihash.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127633443'>nixpkgs.python37Packages.pyatv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127627412'>nixpkgs.python37Packages.python-miio.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127642213'>nixpkgs.python37Packages.robotframework-tools.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917169'>nixpkgs.python37Packages.rpy2.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127633164'>nixpkgs.python37Packages.rubymarshal.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128920595'>nixpkgs.python37Packages.slither-analyzer.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127643187'>nixpkgs.python37Packages.sphinxcontrib-spelling.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915815'>nixpkgs.python37Packages.tensorboardx.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128891124'>nixpkgs.python37Packages.tensorflow-bin.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128894855'>nixpkgs.python37Packages.tensorflow-bin_1.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128895365'>nixpkgs.python37Packages.tensorflow-bin_2.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127635022'>nixpkgs.python37Packages.tiros.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128892090'>nixpkgs.python37Packages.umap-learn.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127623941'>nixpkgs.python37Packages.yappi.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128710458'>nixpkgs.python38Packages.WSME.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127629742'>nixpkgs.python38Packages.agate-sql.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127648198'>nixpkgs.python38Packages.apprise.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127638714'>nixpkgs.python38Packages.avro-python3.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128894205'>nixpkgs.python38Packages.bayesian-optimization.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127631234'>nixpkgs.python38Packages.block-io.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916635'>nixpkgs.python38Packages.browser-cookie3.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127637712'>nixpkgs.python38Packages.cassandra-driver.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128654362'>nixpkgs.python38Packages.cma.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127648150'>nixpkgs.python38Packages.dependency-injector.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128892831'>nixpkgs.python38Packages.django-sampledatahelper.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127645347'>nixpkgs.python38Packages.gipc.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917579'>nixpkgs.python38Packages.google_cloud_bigquery.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127650497'>nixpkgs.python38Packages.google_cloud_container.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127647323'>nixpkgs.python38Packages.google_cloud_kms.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127652854'>nixpkgs.python38Packages.google_cloud_spanner.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127649861'>nixpkgs.python38Packages.google_cloud_texttospeech.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127630084'>nixpkgs.python38Packages.google_cloud_translate.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127651273'>nixpkgs.python38Packages.google_cloud_websecurityscanner.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127620310'>nixpkgs.python38Packages.h3.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128890949'>nixpkgs.python38Packages.hmmlearn.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127628536'>nixpkgs.python38Packages.hug.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128891190'>nixpkgs.python38Packages.imbalanced-learn.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127630227'>nixpkgs.python38Packages.iterm2.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127633278'>nixpkgs.python38Packages.jupytext.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128919283'>nixpkgs.python38Packages.labelbox.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127638829'>nixpkgs.python38Packages.macropy.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127621427'>nixpkgs.python38Packages.markdownsuperscript.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128898481'>nixpkgs.python38Packages.mlrose.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922450'>nixpkgs.python38Packages.myfitnesspal.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127633985'>nixpkgs.python38Packages.pg8000.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127634502'>nixpkgs.python38Packages.piep.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128898108'>nixpkgs.python38Packages.piexif.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127633742'>nixpkgs.python38Packages.py-multihash.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127643946'>nixpkgs.python38Packages.pyatv.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917529'>nixpkgs.python38Packages.pysideShiboken.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127646130'>nixpkgs.python38Packages.python-miio.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127624712'>nixpkgs.python38Packages.pywbem.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127653156'>nixpkgs.python38Packages.robotframework-tools.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916192'>nixpkgs.python38Packages.rpy2.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127640111'>nixpkgs.python38Packages.rubymarshal.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127620653'>nixpkgs.python38Packages.shouldbe.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918992'>nixpkgs.python38Packages.slither-analyzer.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915816'>nixpkgs.python38Packages.tensorboardx.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127622647'>nixpkgs.python38Packages.tiros.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128895516'>nixpkgs.python38Packages.umap-learn.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127647691'>nixpkgs.python38Packages.yappi.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128917993'>nixpkgs.qtscriptgenerator.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921427'>nixpkgs.quodlibet-full.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915944'>nixpkgs.quodlibet-without-gst-plugins.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915647'>nixpkgs.quodlibet-xine-full.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922165'>nixpkgs.quodlibet-xine.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922434'>nixpkgs.quodlibet.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128359072'>nixpkgs.rippled-validator-keys-tool.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128365279'>nixpkgs.rnix-hashes.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922816'>nixpkgs.rpcs3.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915074'>nixpkgs.rt.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915077'>nixpkgs.rubyPackages.pango.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916316'>nixpkgs.rubyPackages_2_5.pango.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922831'>nixpkgs.rubyPackages_2_6.pango.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916045'>nixpkgs.rubyPackages_2_7.pango.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128366157'>nixpkgs.scry.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918265'>nixpkgs.seexpr.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921764'>nixpkgs.slither-analyzer.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128916945'>nixpkgs.springLobby.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060751'>nixpkgs.tebreak.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128921231'>nixpkgs.ted.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127620390'>nixpkgs.tests.cc-multilib-clang.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128922473'>nixpkgs.valentina.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128920890'>nixpkgs.virt-manager-qt.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128017591'>nixpkgs.xmr-stak.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952376'>nixpkgs.zanshin.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127632768'>nixpkgs.zfs-replicate.x86_64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128915315'>nixpkgs.libguestfs-with-appliance.x86_64-linux</a>`
</td>
<td>Output size limit exceeded</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127620387'>nixpkgs.remarkable-toolchain.x86_64-linux</a>`
</td>
<td>Output size limit exceeded</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/127652324'>nixpkgs.retdec-full.x86_64-linux</a>`
</td>
<td>Output size limit exceeded</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128918532'>nixpkgs.swiftshader.x86_64-linux</a>`
</td>
<td>Output size limit exceeded</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952319'>nixos.tests.initrd-network-openvpn.x86_64-linux</a>`
</td>
<td>Timed out</td>
</tr>
</table>

### aarch64-linux

 * 63 issues
Failure table
<table>
<thead><tr>
<th>job</th>
<th>status</th>
</tr></thead>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/129060740'>nixos.closures.gnome3.aarch64-linux</a>`

- **=> Cached failure** `gegl-0.4.26`
 <a href='https://hydra.nixos.org/build/129060740/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/129060740/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/129060740/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128912010'>build 128912010</a>
- **=> Cached failure** `tracker-2.3.4`
 <a href='https://hydra.nixos.org/build/129060740/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/129060740/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/129060740/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128907088'>build 128907088</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/129060670'>nixos.closures.pantheon.aarch64-linux</a>`

- **=> Failed** `tracker-2.3.4`
 <a href='https://hydra.nixos.org/build/129060670/nixlog/4'>log</a>, <a href='https://hydra.nixos.org/build/129060670/nixlog/4/raw'>raw</a>, <a href='https://hydra.nixos.org/build/129060670/nixlog/4/tail'>tail</a>
- **=> Cached failure** `tracker-2.3.4`
 <a href='https://hydra.nixos.org/build/128907088'>build 128907088</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952577'>nixos.tests.agda.aarch64-linux</a>`

- **=> Failed** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/128952577/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952577/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952577/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952272'>build 128952272</a>
- **=> Cached failure** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/127851357'>build 127851357</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951642'>nixos.tests.gnome3-xorg.aarch64-linux</a>`

- **=> Cached failure** `gegl-0.4.26`
 <a href='https://hydra.nixos.org/build/128951642/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951642/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951642/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128912010'>build 128912010</a>
- **=> Cached failure** `tracker-2.3.4`
 <a href='https://hydra.nixos.org/build/128951642/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951642/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951642/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128907088'>build 128907088</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951989'>nixos.tests.gnome3.aarch64-linux</a>`

- **=> Cached failure** `gegl-0.4.26`
 <a href='https://hydra.nixos.org/build/128951989/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951989/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951989/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128912010'>build 128912010</a>
- **=> Cached failure** `tracker-2.3.4`
 <a href='https://hydra.nixos.org/build/128951989/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951989/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951989/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128907088'>build 128907088</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951822'>nixos.tests.grub.aarch64-linux</a>`

- **=> Failed** `nixos-boot-disk`
 <a href='https://hydra.nixos.org/build/128951822/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951822/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951822/nixlog/2/tail'>tail</a>
- **=> Failed** `nixos-boot-disk`
 <a href='https://hydra.nixos.org/build/128951187'>build 128951187</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952272'>nixos.tests.hocker-fetchdocker.aarch64-linux</a>`

- **=> Failed** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/128952272/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952272/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952272/nixlog/2/tail'>tail</a>
- **=> Cached failure** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/127851357'>build 127851357</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952374'>nixos.tests.initrd-network-openvpn.aarch64-linux</a>`

- **=> Failed** `nixos-boot-disk`
 <a href='https://hydra.nixos.org/build/128952374/nixlog/3'>log</a>, <a href='https://hydra.nixos.org/build/128952374/nixlog/3/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952374/nixlog/3/tail'>tail</a>
- **=> Failed** `nixos-boot-disk`
 <a href='https://hydra.nixos.org/build/128951113'>build 128951113</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952208'>nixos.tests.installed-tests.fwupd.aarch64-linux</a>`

- **=> Failed** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/128952208/nixlog/6'>log</a>, <a href='https://hydra.nixos.org/build/128952208/nixlog/6/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952208/nixlog/6/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952272'>build 128952272</a>
- **=> Cached failure** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/127851357'>build 127851357</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951775'>nixos.tests.installed-tests.gnome-photos.aarch64-linux</a>`

- **=> Cached failure** `gegl-0.4.26`
 <a href='https://hydra.nixos.org/build/128951775/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951775/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951775/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128912010'>build 128912010</a>
- **=> Cached failure** `tracker-2.3.4`
 <a href='https://hydra.nixos.org/build/128951775/nixlog/1'>log</a>, <a href='https://hydra.nixos.org/build/128951775/nixlog/1/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951775/nixlog/1/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128907088'>build 128907088</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952643'>nixos.tests.jackett.aarch64-linux</a>`

- **=> Failed** `mono-5.20.1.27`
 <a href='https://hydra.nixos.org/build/128952643/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952643/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952643/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951648'>build 128951648</a>
- **=> Cached failure** `mono-5.20.1.27`
 <a href='https://hydra.nixos.org/build/128905649'>build 128905649</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952756'>nixos.tests.lidarr.aarch64-linux</a>`

- **=> Failed** `mono-5.20.1.27`
 <a href='https://hydra.nixos.org/build/128952756/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952756/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952756/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951648'>build 128951648</a>
- **=> Cached failure** `mono-5.20.1.27`
 <a href='https://hydra.nixos.org/build/128905649'>build 128905649</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952251'>nixos.tests.pantheon.aarch64-linux</a>`

- **=> Failed** `tracker-2.3.4`
 <a href='https://hydra.nixos.org/build/128952251/nixlog/5'>log</a>, <a href='https://hydra.nixos.org/build/128952251/nixlog/5/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952251/nixlog/5/tail'>tail</a>, <a href='https://hydra.nixos.org/build/129060670'>build 129060670</a>
- **=> Cached failure** `tracker-2.3.4`
 <a href='https://hydra.nixos.org/build/128907088'>build 128907088</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952843'>nixos.tests.radarr.aarch64-linux</a>`

- **=> Failed** `mono-5.20.1.27`
 <a href='https://hydra.nixos.org/build/128952843/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952843/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952843/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128951648'>build 128951648</a>
- **=> Cached failure** `mono-5.20.1.27`
 <a href='https://hydra.nixos.org/build/128905649'>build 128905649</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951872'>nixos.tests.redmine.mysql.aarch64-linux</a>`

- **=> Failed** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/128951872/nixlog/14'>log</a>, <a href='https://hydra.nixos.org/build/128951872/nixlog/14/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951872/nixlog/14/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952272'>build 128952272</a>
- **=> Cached failure** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/127851357'>build 127851357</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952042'>nixos.tests.redmine.pgsql.aarch64-linux</a>`

- **=> Failed** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/128952042/nixlog/8'>log</a>, <a href='https://hydra.nixos.org/build/128952042/nixlog/8/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952042/nixlog/8/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952272'>build 128952272</a>
- **=> Cached failure** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/127851357'>build 127851357</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952743'>nixos.tests.rxe.aarch64-linux</a>`

- **=> Failed** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/128952743/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952743/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952743/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952272'>build 128952272</a>
- **=> Cached failure** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/127851357'>build 127851357</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952744'>nixos.tests.slurm.aarch64-linux</a>`

- **=> Failed** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/128952744/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128952744/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952744/nixlog/2/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952272'>build 128952272</a>
- **=> Cached failure** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/127851357'>build 127851357</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128951648'>nixos.tests.sonarr.aarch64-linux</a>`

- **=> Failed** `mono-5.20.1.27`
 <a href='https://hydra.nixos.org/build/128951648/nixlog/2'>log</a>, <a href='https://hydra.nixos.org/build/128951648/nixlog/2/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128951648/nixlog/2/tail'>tail</a>
- **=> Cached failure** `mono-5.20.1.27`
 <a href='https://hydra.nixos.org/build/128905649'>build 128905649</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>

`<a href='https://hydra.nixos.org/build/128952050'>nixos.tests.spacecookie.aarch64-linux</a>`

- **=> Failed** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/128952050/nixlog/10'>log</a>, <a href='https://hydra.nixos.org/build/128952050/nixlog/10/raw'>raw</a>, <a href='https://hydra.nixos.org/build/128952050/nixlog/10/tail'>tail</a>, <a href='https://hydra.nixos.org/build/128952272'>build 128952272</a>
- **=> Cached failure** `ghc-8.6.5-binary`
 <a href='https://hydra.nixos.org/build/127851357'>build 127851357</a>

</td>
<td>Dependency failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952354'>nixos.tests.certmgr.systemd.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952438'>nixos.tests.containers-physical_interfaces.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952917'>nixos.tests.gocd-agent.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060748'>nixos.tests.initrd-network-ssh.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951525'>nixos.tests.installed-tests.xdg-desktop-portal.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060680'>nixos.tests.installer.simpleUefiGrub.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060643'>nixos.tests.installer.simpleUefiGrubSpecialisation.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952439'>nixos.tests.moinmoin.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952277'>nixos.tests.networking.networkd.macvlan.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952041'>nixos.tests.networkingProxy.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952215'>nixos.tests.prosody.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951800'>nixos.tests.runInMachine.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952343'>nixos.tests.systemd-boot.update.aarch64-linux</a>`
</td>
<td>Failed</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060718'>nixos.closures.kde.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060724'>nixos.closures.xfce.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952121'>nixos.tests.enlightenment.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951875'>nixos.tests.firefox-esr.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952048'>nixos.tests.firefox.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952832'>nixos.tests.fontconfig-default-fonts.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952324'>nixos.tests.i3wm.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952214'>nixos.tests.installed-tests.flatpak.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952588'>nixos.tests.installed-tests.gjs.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951579'>nixos.tests.installed-tests.ibus.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952569'>nixos.tests.jitsi-meet.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952068'>nixos.tests.keymap.azerty.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952390'>nixos.tests.keymap.colemak.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952805'>nixos.tests.keymap.dvorak.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951607'>nixos.tests.keymap.dvp.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951844'>nixos.tests.keymap.neo.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952328'>nixos.tests.keymap.qwertz.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951954'>nixos.tests.lightdm.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/129060756'>nixos.tests.mumble.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952204'>nixos.tests.plasma5.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952030'>nixos.tests.pt2-clone.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951887'>nixos.tests.sddm.autoLogin.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128951583'>nixos.tests.sddm.default.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952176'>nixos.tests.shattered-pixel-dungeon.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952682'>nixos.tests.systemd.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952527'>nixos.tests.xautolock.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952691'>nixos.tests.xfce.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952284'>nixos.tests.xrdp.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952687'>nixos.tests.xss-lock.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
<tr>
<td>
`<a href='https://hydra.nixos.org/build/128952891'>nixos.tests.yabar.aarch64-linux</a>`
</td>
<td>Timed out</td>
</tr>
</table>

## Problematic dependencies

<table>
<tr>
<th>name</th><th>count</th>
</tr>
<tr>
<td>
x86_64-linux `kmime-20.08.1`

- nixpkgs.libsForQt512.akonadi-calendar.x86_64-linux
- nixpkgs.libsForQt512.akonadi-contacts.x86_64-linux
- nixpkgs.libsForQt512.akonadi-import-wizard.x86_64-linux
- nixpkgs.libsForQt512.akonadi-mime.x86_64-linux
- nixpkgs.libsForQt512.akonadi-notes.x86_64-linux
- nixpkgs.libsForQt512.akonadi-search.x86_64-linux
- nixpkgs.libsForQt512.calendarsupport.x86_64-linux
- nixpkgs.libsForQt512.eventviews.x86_64-linux
- nixpkgs.libsForQt512.incidenceeditor.x86_64-linux
- nixpkgs.libsForQt512.kdepim-addons.x86_64-linux
- nixpkgs.libsForQt512.kdepim-apps-libs.x86_64-linux
- nixpkgs.libsForQt512.kdepim-runtime.x86_64-linux
- nixpkgs.libsForQt512.kimap.x86_64-linux
- nixpkgs.libsForQt512.kitinerary.x86_64-linux
- nixpkgs.libsForQt512.kldap.x86_64-linux
- nixpkgs.libsForQt512.kmail-account-wizard.x86_64-linux
- nixpkgs.libsForQt512.kmailtransport.x86_64-linux
- nixpkgs.libsForQt512.kmbox.x86_64-linux
- nixpkgs.libsForQt512.ksmtp.x86_64-linux
- nixpkgs.libsForQt512.libgravatar.x86_64-linux
- nixpkgs.libsForQt512.libkdepim.x86_64-linux
- nixpkgs.libsForQt512.libksieve.x86_64-linux
- nixpkgs.libsForQt512.mailcommon.x86_64-linux
- nixpkgs.libsForQt512.mailimporter.x86_64-linux
- nixpkgs.libsForQt512.messagelib.x86_64-linux
- nixpkgs.libsForQt512.pim-sieve-editor.x86_64-linux
- nixpkgs.libsForQt512.pimcommon.x86_64-linux

</td>
<td>45</td>
</tr>
<tr>
<td>
aarch64-linux `ghc-8.6.5-binary`

- nixos.tests.agda.aarch64-linux
- nixos.tests.hocker-fetchdocker.aarch64-linux
- nixos.tests.installed-tests.fwupd.aarch64-linux
- nixos.tests.redmine.mysql.aarch64-linux
- nixos.tests.redmine.pgsql.aarch64-linux
- nixos.tests.rxe.aarch64-linux
- nixos.tests.slurm.aarch64-linux
- nixos.tests.spacecookie.aarch64-linux

</td>
<td>16</td>
</tr>
<tr>
<td>
i686-linux `SHA-1.6.4.4`

- nixos.closures.gnome3.i686-linux
- nixos.tests.gnome3-xorg.i686-linux
- nixos.tests.gnome3.i686-linux
- nixos.tests.hocker-fetchdocker.i686-linux
- nixos.tests.installed-tests.fwupd.i686-linux
- nixos.tests.redmine.mysql.i686-linux
- nixos.tests.redmine.pgsql.i686-linux
- nixos.tests.rxe.i686-linux
- nixos.tests.slurm.i686-linux
- nixos.tests.xmonad.i686-linux

</td>
<td>13</td>
</tr>
<tr>
<td>
i686-linux `aeson-1.4.7.1`

- nixos.closures.gnome3.i686-linux
- nixos.tests.agda.i686-linux
- nixos.tests.gnome3-xorg.i686-linux
- nixos.tests.gnome3.i686-linux
- nixos.tests.hocker-fetchdocker.i686-linux
- nixos.tests.installed-tests.fwupd.i686-linux
- nixos.tests.rxe.i686-linux
- nixos.tests.slurm.i686-linux
- nixos.tests.spacecookie.i686-linux
- nixos.tests.xmonad.i686-linux

</td>
<td>12</td>
</tr>
<tr>
<td>
i686-linux `OVMF-201911`

- nixos.tests.installer.simpleUefiGrub.i686-linux
- nixos.tests.installer.simpleUefiGrubSpecialisation.i686-linux
- nixos.tests.installer.simpleUefiSystemdBoot.i686-linux
- nixos.tests.systemd-boot.basic.i686-linux
- nixos.tests.systemd-boot.fallback.i686-linux
- nixos.tests.systemd-boot.update.i686-linux

</td>
<td>12</td>
</tr>
<tr>
<td>
x86_64-linux `kpimtextedit-20.08.1`

- nixpkgs.libsForQt512.kalarmcal.x86_64-linux
- nixpkgs.libsForQt512.kcalutils.x86_64-linux
- nixpkgs.libsForQt512.kdepim-apps-libs.x86_64-linux
- nixpkgs.libsForQt512.kidentitymanagement.x86_64-linux
- nixpkgs.libsForQt512.ktnef.x86_64-linux
- nixpkgs.libsForQt512.libkleo.x86_64-linux

</td>
<td>11</td>
</tr>
<tr>
<td>
aarch64-linux `tracker-2.3.4`

- nixos.closures.gnome3.aarch64-linux
- nixos.closures.pantheon.aarch64-linux
- nixos.tests.gnome3-xorg.aarch64-linux
- nixos.tests.gnome3.aarch64-linux
- nixos.tests.installed-tests.gnome-photos.aarch64-linux
- nixos.tests.pantheon.aarch64-linux

</td>
<td>8</td>
</tr>
<tr>
<td>
aarch64-linux `mono-5.20.1.27`

- nixos.tests.jackett.aarch64-linux
- nixos.tests.lidarr.aarch64-linux
- nixos.tests.radarr.aarch64-linux
- nixos.tests.sonarr.aarch64-linux

</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-linux `libkgapi-20.08.1`

- nixpkgs.libsForQt512.akonadi-calendar.x86_64-linux
- nixpkgs.libsForQt512.akonadi-import-wizard.x86_64-linux
- nixpkgs.libsForQt512.kdepim-addons.x86_64-linux
- nixpkgs.libsForQt512.kmail-account-wizard.x86_64-linux
- nixpkgs.libsForQt512.kmailtransport.x86_64-linux
- nixpkgs.libsForQt512.libksieve.x86_64-linux
- nixpkgs.libsForQt512.mailcommon.x86_64-linux
- nixpkgs.libsForQt512.pim-sieve-editor.x86_64-linux

</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-linux `library_hello-world_latest-config.json`

- nixos.tests.hocker-fetchdocker.x86_64-linux

</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-linux `jvmci-19.3-b05`

- nixpkgs.babashka.x86_64-linux
- nixpkgs.clj-kondo.x86_64-linux
- nixpkgs.graalvm8.x86_64-linux

</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-linux `foundationdb-6.0.18`

- nixpkgs.python27Packages.foundationdb60.x86_64-linux
- nixpkgs.python37Packages.foundationdb60.x86_64-linux
- nixpkgs.python38Packages.foundationdb60.x86_64-linux

</td>
<td>6</td>
</tr>
<tr>
<td>
aarch64-linux `gegl-0.4.26`

- nixos.closures.gnome3.aarch64-linux
- nixos.tests.gnome3-xorg.aarch64-linux
- nixos.tests.gnome3.aarch64-linux
- nixos.tests.installed-tests.gnome-photos.aarch64-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
aarch64-linux `nixos-boot-disk`

- nixos.tests.grub.aarch64-linux
- nixos.tests.initrd-network-openvpn.aarch64-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `docker-layer-ca4f61b1923c10e9eb81228bd46bee1dfba02b9c7dac1844527a734752688ede.tar.gz`

- nixos.tests.hocker-fetchdocker.x86_64-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
i686-linux `hydra-2020-10-20`

- nixos.tests.hydra-db-migration.mig.i686-linux
- nixos.tests.hydra.hydra-unstable.i686-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
i686-linux `prometheus-2.20.1`

- nixos.tests.prometheus.i686-linux
- nixos.tests.trickster.i686-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `seexpr-2.11`

- nixpkgs.appleseed.x86_64-linux
- nixpkgs.python27Packages.appleseed.x86_64-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `skein-0.8.0-maven-repo`

- nixpkgs.python37Packages.skein.x86_64-linux
- nixpkgs.python38Packages.skein.x86_64-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `python3.8-pyside-shiboken-1.2.4`

- nixpkgs.python38Packages.pyside.x86_64-linux
- nixpkgs.python38Packages.pysideTools.x86_64-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `ruby2.6.6-pango-3.4.1`

- nixpkgs.rubyPackages.gtk2.x86_64-linux
- nixpkgs.rubyPackages_2_6.gtk2.x86_64-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `sage-tests-8.9`

- nixpkgs.sage.x86_64-linux
- nixpkgs.sageWithDoc.x86_64-linux

</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `python2.7-pywbem-1.0.2`

- nixpkgs.check-esxi-hardware.x86_64-linux

</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-linux `sbv-7.13`

- nixpkgs.petrinizer.x86_64-linux

</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-linux `python2.7-zc.lockfile-2.0`

- nixpkgs.python27Packages.pytest-services.x86_64-linux

</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-linux `python3.7-JPype1-1.0.2`

- nixpkgs.python37Packages.JayDeBeApi.x86_64-linux

</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-linux `bcachefs-tools-2020-04-04`

- nixos.tests.bcachefs.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `beanstalkd-1.12`

- nixos.tests.beanstalkd.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `rocksdb-6.10.2`

- nixos.tests.blockbook-frontend.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `clickhouse-20.5.2.7`

- nixos.tests.clickhouse.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `perl5.32.0-Unicode-UTF8-0.62`

- nixos.tests.convos.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `ejabberd-20.03`

- nixos.tests.ejabberd.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `python3.8-python-efl-1.24.0`

- nixos.tests.enlightenment.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `php-calendar-7.3.23`

- nixos.tests.grocy.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `python3.8-pycognito-0.1.3`

- nixos.tests.home-assistant.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `grafana-loki-1.6.1`

- nixos.tests.loki.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `gradle-6.6`

- nixos.tests.mxisd.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `mbuffer-20200505`

- nixos.tests.sanoid.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `sope-5.0.0`

- nixos.tests.sogo.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `VictoriaMetrics-1.40.0`

- nixos.tests.victoriametrics.i686-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `rust_url-1.6.0`

- nixpkgs.cargo-download.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `FSharp.Compiler.Service-0.0.90`

- nixpkgs.dotnetPackages.FSharpAutoComplete.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `googleapis-cpp-cmakefiles-0.1.5`

- nixpkgs.google-cloud-cpp.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `idris-sdl2-0.1.1`

- nixpkgs.idrisPackages.pacman.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `ocaml4.08.1-x509-0.11.2`

- nixpkgs.jackline.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `ostinato.desktop`

- nixpkgs.ostinato.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `perl5.30.3-Math-BigInt-Lite-0.19`

- nixpkgs.perl530Packages.MathPlanePath.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `CNTK-2.7`

- nixpkgs.python27Packages.cntk.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python2.7-ECPy-1.2.3`

- nixpkgs.python27Packages.ledgerblue.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.7-piexif-1.1.3`

- nixpkgs.python37Packages.Nikola.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.7-umap-learn-0.3.10`

- nixpkgs.python37Packages.scikit-tda.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.8-piexif-1.1.3`

- nixpkgs.python38Packages.Nikola.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.8-umap-learn-0.3.10`

- nixpkgs.python38Packages.scikit-tda.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `arm-none-eabihf-stage-static-gcc-debug-9.3.0`

- nixpkgs.qmk_firmware.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `ruby2.5.8-pango-3.4.1`

- nixpkgs.rubyPackages_2_5.gtk2.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `ruby2.7.1-pango-3.4.1`

- nixpkgs.rubyPackages_2_7.gtk2.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `libtoggl-7.4.231`

- nixpkgs.toggldesktop.x86_64-linux

</td>
<td>2</td>
</tr>
<tr>
<td>
i686-linux `yabar-unstable-2018-01-18`

- nixos.tests.yabar.i686-linux

</td>
<td>1</td>
</tr>
<tr>
<td>
i686-linux `noto-fonts-emoji-unstable-2020-08-20`

- nixos.tests.yabar.i686-linux

</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-linux `ocaml4.10.0-tls-0.12.4`

- nixpkgs.dune-release.x86_64-linux

</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-linux `ocaml4.10.0-mirage-crypto-pk-0.8.5`

- nixpkgs.dune-release.x86_64-linux

</td>
<td>1</td>
</tr>
</table>

Generated by [eval-report](https://github.com/samueldr/nix-review-tools/blob/master/eval-report)
