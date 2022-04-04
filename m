From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2021.20211227 -> 2021-final
Date: Mon, 04 Apr 2022 22:15:22 +0000
Message-ID: <167229.c1088065660@nixpkgs.nixlore.dev>
In-Reply-To: <167229@nixpkgs.nixlore.dev>
References: <167229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167229#issuecomment-1088065660
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 167229` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- asymptote
- dwarf-fortress-packages.dwarf-therapist-original
- frescobaldi
- herwig
- librsb
- octave-jit
- octavePackages.dicom
- octavePackages.fem-fenics
- octavePackages.gsl
- octavePackages.level-set
- octavePackages.ocl
- octavePackages.sparsersb
- octavePackages.strings
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.video
- octavePackages.vrml

  88 packages failed to build:

- asciidoc-full
- asciidoc-full-with-plugins
- auto-multiple-choice
- dblatexFull
- eclib
- gama
- giac
- gp2c
- kakounePlugins.rep
- lcalc
- minc_widgets
- octave
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.parallel
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.windows
- octavePackages.zeromq
- pari
- pynac
- python310Packages.cypari2
- python310Packages.cysignals
- python310Packages.fpylll
- python310Packages.pplpy
- python310Packages.primecountpy
- python310Packages.rivet
- python310Packages.rpy2
- python39Packages.cypari2
- python39Packages.cysignals
- python39Packages.fpylll
- python39Packages.pplpy
- python39Packages.primecountpy
- rivet (python39Packages.rivet)
- python39Packages.rpy2
- rWrapper
- sherpa
- singular
- texmacs
- thepeg
- xyce
- xyce-parallel

  43 packages built:

- R
- auctex
- biber
- blahtexml
- cddlib
- dblatex
- dot2tex (python39Packages.dot2tex)
- fldigi
- fltk
- fltk14
- gfan
- gmsh
- ja2-stracciatella
- lilypond
- lilypond-with-fonts
- manim
- ne
- nuweb
- ocamlPackages.ocaml-r
- postgresql11Packages.plr
- postgresql12Packages.plr
- postgresql13Packages.plr
- postgresql14Packages.plr
- python310Packages.dot2tex
- python310Packages.pypandoc
- python310Packages.sphinxcontrib-bayesnet
- python310Packages.sphinxcontrib-tikz
- python39Packages.pypandoc
- python39Packages.sphinxcontrib-bayesnet
- python39Packages.sphinxcontrib-tikz
- sagetex
- spark
- spark_3_1
- tectonic
- texlive.combined.scheme-basic
- texlive.combined.scheme-context
- texlive.combined.scheme-full
- texlive.combined.scheme-gust
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- texlive.combined.scheme-tetex
