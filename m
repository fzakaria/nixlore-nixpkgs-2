From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 13 Jun 2022 19:34:54 +0000
Message-ID: <174634.c1154351718@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#issuecomment-1154351718
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt4 has been EOL since the end of 2015 and a lot of distributions removed it years ago (e.g. Ubuntu 20.04). #33248 was opened in 2017.

I tried to update what I could, but these aren't my packages, so this will still end up removing a few dozen packages.

I'm notifying you, because you are listed as maintainer for one or more of these packages.

Maintainer(s) | Package(s)
--- | ---
tstrobel (has no github handle or id in maintainers/maintainer-list.nix) | `omapd`
@7c6f434c | `eql` `dssi` `fmbt`
@FRidh | `ssr`
@Forkk | `screencloud`
@Hodapp87 | `appleseed` `structure-synth` `seexpr`
@MarcWeber | `yate` `scribus_1_4`
@Mounium | `aliza`
@Yarny0 | `clickshare-csc1`
@bjornfor | `qwt6_qt4`
@bugworm | `qtstyleplugin-kvantum-qt4`
@cillianderoiste | `hydrogen_0`
@coroa | `fbreader`
@danielbarter | `avogadro`
@dezgeg | `gambatte`
@drperceptron | `tworld2`
@edwtjo @offlinehacker | `dogecoin`
@ehmry | `acoustidFingerprinter`
@eikek | `sqliteman`
@fgaz | `qremotecontrol-server` `miniaudicle`
@gebner | `ibus-qt`
@infinisil | `namecoin` (GUI support)
@lebastr | `qmidiroute`
@leenaars | `animbar`
@magnetophon @pmahoney | `faust2(alqt\|jaqt\|lv2)`
@orivej-nixos | `qmetro`
@pSub | `valkyrie`
@peterhoeg | `qscintilla-qt4`
@puffnfresh | `natron`
@qknight | `qt-mobility` `keepassx` `keepassx2`
@roconnor | `texmacs` (only darwin version)
@steveeJ | `cups-kyodialog3`
@svanderburg @orivej-nixos @lovek323 | `qt4`
@svanderburg | `qca2` `pyqt4`
@vanzef | `qtscrobbler`
@viric | `scantailor` `qucs`
nobody | `subdownloader` `qshowdiff` `windows.jom` `resim` `navipowm` `qtscriptgenerator` `qimageblitz` `libbluedevil` `prison` `ntrack` `libjreen` `libdbusmenu_qt` `qfsm` `pyside*`
