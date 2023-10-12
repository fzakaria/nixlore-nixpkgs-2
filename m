From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: enable crypt on linux
Date: Thu, 12 Oct 2023 14:17:09 +0000
Message-ID: <260442.c1759698915@nixpkgs.nixlore.dev>
In-Reply-To: <260442@nixpkgs.nixlore.dev>
References: <260442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260442#issuecomment-1759698915
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
4 packages failed to build:
emacsPackages.ada-mode gnat11 gnat11.info gnat11.man

109 packages built:
akku alire ao coreboot-toolchain.aarch64 coreboot-toolchain.arm coreboot-toolchain.i386 coreboot-toolchain.nds32le coreboot-toolchain.ppc64 coreboot-toolchain.riscv coreboot-toolchain.x64 dico fetch
-scm freetalk gash gash-utils ghdl ghdl-llvm gnat gnat-bootstrap gnat-bootstrap11 gnat.info gnat.man gnat13 gnat13.info gnat13.man gnatcoll-core gnatcoll-db2ada gnatcoll-gmp gnatcoll-iconv gnatcoll-
lzma gnatcoll-omp gnatcoll-postgres gnatcoll-python3 gnatcoll-readline gnatcoll-sql gnatcoll-sqlite gnatcoll-syslog gnatcoll-xref gnatcoll-zlib gnatinspect gnome.aisleriot gnu-shepherd gnucash gprbu
ild gprbuild-boot guile guile-avahi guile-cairo guile-commonmark guile-config guile-fibers guile-gcrypt guile-git guile-gnutls guile-goblins guile-hall guile-json guile-lib guile-lzma guile-ncurses
guile-opengl guile-reader guile-sdl2 guile-semver guile-sqlite3 guile-ssh guile-zlib guile.dev guile.info gwrap haunt kakounePlugins.kakoune-rainbow lepton-eda libchop libctl libmatheval lsh mcron o
cserv pinentry-rofi python310Packages.cocotb python310Packages.cocotb.dist python310Packages.meep python310Packages.myhdl python310Packages.myhdl.dist python311Packages.cocotb python311Packages.coco
tb.dist python311Packages.meep python311Packages.myhdl python311Packages.myhdl.dist scheme-bytestructures skribilo slibGuile spark2014 trackballs weechat weechat-unwrapped weechat-unwrapped.guile we
echat-unwrapped.lua weechat-unwrapped.man weechat-unwrapped.perl weechat-unwrapped.php weechat-unwrapped.python weechat-unwrapped.ruby weechat-unwrapped.tcl xbindkeys xmlada yosys-ghdl zrythm
```
