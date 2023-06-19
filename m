From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprutil: 1.6.1 -> 1.6.3
Date: Mon, 19 Jun 2023 09:28:11 +0000
Message-ID: <228772.c1596835834@nixpkgs.nixlore.dev>
In-Reply-To: <228772@nixpkgs.nixlore.dev>
References: <228772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228772#issuecomment-1596835834
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 228772` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- davinci-resolve
- pantheon.file-roller
- zkfuse

  1 package failed to build:

- mapcache

  126 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev ,apacheHttpdPackages_2_4.apacheHttpd.dev ,apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc ,apacheHttpdPackages_2_4.apacheHttpd.doc ,apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man ,apacheHttpdPackages_2_4.apacheHttpd.man ,apacheHttpd_2_4.man)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- mod_ca (apacheHttpdPackages.mod_ca)
- mod_crl (apacheHttpdPackages.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- mod_csr (apacheHttpdPackages.mod_csr)
- mod_dnssd (apacheHttpdPackages.mod_dnssd)
- mod_fastcgi (apacheHttpdPackages.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- mod_ocsp (apacheHttpdPackages.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- mod_pkcs12 (apacheHttpdPackages.mod_pkcs12)
- mod_python (apacheHttpdPackages.mod_python)
- mod_scep (apacheHttpdPackages.mod_scep)
- mod_spkac (apacheHttpdPackages.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mod_timestamp (apacheHttpdPackages.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- aprutil
- aprutil.dev
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- cabal2nix
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
- dep2nix
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- git-doc (git-doc.debug ,git-doc.doc ,gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
- gnome.file-roller
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-terminal
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- gnome.nautilus-python.dev
- gnome.nautilus-python.devdoc
- gnome.nautilus-python.doc
- gnome.nautilus.dev
- gnome.nautilus.devdoc
- haskellPackages.cabal2nix-unstable
- haxe (haxe_4_2)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- hydra_unstable
- ikiwiki-full
- log4cxx
- mate.mate-user-share
- modsecurity_standalone
- modsecurity_standalone.nginx
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- neko
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- pantheon.file-roller-contract
- patroni
- patroni.dist
- perl534Packages.GoferTransporthttp
- perl534Packages.GoferTransporthttp.devdoc
- perl534Packages.SVNSimple
- perl534Packages.SVNSimple.devdoc
- perl534Packages.libapreq2
- perl534Packages.mod_perl2
- perl534Packages.mod_perl2.devdoc
- perl536Packages.GoferTransporthttp
- perl536Packages.GoferTransporthttp.devdoc
- perl536Packages.SVNSimple
- perl536Packages.SVNSimple.devdoc
- perl536Packages.libapreq2
- perl536Packages.mod_perl2
- perl536Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- python310Packages.pysvn
- ydiff (python310Packages.ydiff)
- ydiff.dist (python310Packages.ydiff.dist)
- python311Packages.pysvn
- python311Packages.ydiff
- python311Packages.ydiff.dist
- rabbitvcs
- rabbitvcs.cli
- rabbitvcs.dist
- rapidsvn
- redwax-tool
- serf
- subversion
- subversion.dev
- subversion.man
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn-all-fast-export
- svn2git
- svnfs
- tomcat_connectors
- vcstool
- vcstool.dist
- wp4nix
- xsecurelock
