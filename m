From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprutil: 1.6.1 -> 1.6.3
Date: Mon, 19 Jun 2023 15:58:58 +0000
Message-ID: <228772.c1597427138@nixpkgs.nixlore.dev>
In-Reply-To: <228772@nixpkgs.nixlore.dev>
References: <228772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228772#issuecomment-1597427138
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 228772` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- gnome.nautilus-python
- gnome.nautilus-python.dev
- gnome.nautilus-python.devdoc
- gnome.nautilus-python.doc
- mate.mate-user-share
- python310Packages.pysvn
- python311Packages.pysvn
- xsecurelock

  83 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev ,apacheHttpdPackages_2_4.apacheHttpd.dev ,apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc ,apacheHttpdPackages_2_4.apacheHttpd.doc ,apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man ,apacheHttpdPackages_2_4.apacheHttpd.man ,apacheHttpd_2_4.man)
- mod_ca (apacheHttpdPackages.mod_ca)
- mod_crl (apacheHttpdPackages.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- mod_csr (apacheHttpdPackages.mod_csr)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- mod_ocsp (apacheHttpdPackages.mod_ocsp)
- mod_pkcs12 (apacheHttpdPackages.mod_pkcs12)
- mod_python (apacheHttpdPackages.mod_python)
- mod_scep (apacheHttpdPackages.mod_scep)
- mod_spkac (apacheHttpdPackages.mod_spkac)
- mod_timestamp (apacheHttpdPackages.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- aprutil
- aprutil.dev
- cabal2nix
- dep2nix
- git-doc (git-doc.doc ,gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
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
- log4cxx
- mapcache
- modsecurity_standalone
- modsecurity_standalone.nginx
- neko
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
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
- ydiff (python310Packages.ydiff)
- ydiff.dist (python310Packages.ydiff.dist)
- python311Packages.ydiff
- python311Packages.ydiff.dist
- rapidsvn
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
