From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplotlib: 3.4.1 -> 3.4.2
Date: Sat, 29 May 2021 09:42:22 +0000
Message-ID: <124854.c850805085@nixpkgs.nixlore.dev>
In-Reply-To: <124854@nixpkgs.nixlore.dev>
References: <124854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124854#issuecomment-850805085
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124854` at 20a4f271 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- deeptools
- hydrus
- impressive
- odpdown
- opentsdb
- pig
- polymake
- processing
- python38Packages.HTSeq
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.ignite
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.textacy
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.python-csxcad
- python39Packages.python-openems
- spark
- spring
- springLobby

  15 packages failed to build:

- python38Packages.dask-image <https://gist.github.com/56bc1f334ac1565848f0b42d08db1c4a>
- python38Packages.descartes <https://gist.github.com/0febf9d54c3db24b3d122d2a80adfe7d>
- python38Packages.dftfit <https://gist.github.com/54973eaba2686e551a22a32ea72ce4dd>
- python38Packages.lammps-cython <https://gist.github.com/76d7c2802bf3d726f1577c6f2dbee2e3>
- python38Packages.mlxtend <https://gist.github.com/0d526b4ea736181e0fa7f01ca26d66f1>
- python38Packages.pymatgen-lammps <https://gist.github.com/3f7a69ab9a530be4c260976395a0285d>
- python38Packages.sklearn-deap <https://gist.github.com/dc2830c171833c05d7d0a4bc715f740d>
- python38Packages.trackpy <https://gist.github.com/70caaa258c5c171fb8b1be3ec4e3a455>
- python39Packages.basemap <https://gist.github.com/02703fbd07e8d21451ea7e249026cb0d>
- python39Packages.dask-image <https://gist.github.com/175c1c78df510fe8f8d85a831825a697>
- python39Packages.descartes <https://gist.github.com/43980519ee2a75d9df68ec169e5a30c7>
- python39Packages.mlxtend <https://gist.github.com/b4abc6e46a9730b1f4a84dbbcff68b3a>
- python39Packages.pymatgen-lammps <https://gist.github.com/27e59479a6a6e387d755cf196213aef6>
- python39Packages.sklearn-deap <https://gist.github.com/518aae6f0a555e9f962a0317110d7ae6>
- python39Packages.trackpy <https://gist.github.com/138f1a62fb184c9b9dbd87ef23f179e5>

  308 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alloy (alloy5)
- alloy4
- amidst
- antlr
- antlr3 (antlr3_5)
- ...

  159 packages built successfully:

- anki
- ankisyncd
- asciidoc-full-with-plugins
- corrscope
- datasette (python38Packages.datasette)
- evillimiter
- fdroidserver
- flatcam
- flent
- fop
- graph-cli
- igraph
- image-analyzer
- jre8 (jre8_headless)
- mnemosyne
- psrecord
- pyspread
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.booleanoperations
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.defcon
- python38Packages.dnachisel
- python38Packages.dufte
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.glymur
- python38Packages.gpy
- python38Packages.gpyopt
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.hyppo
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.ipydatawidgets
- python38Packages.ipympl
- python38Packages.kmapper
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.markdown-it-py
- python38Packages.matplotlib
- python38Packages.mdit-py-plugins
- python38Packages.memory_profiler
- python38Packages.mplfinance
- python38Packages.mutatormath
- python38Packages.nbsmoke
- python38Packages.nbval
- python38Packages.osmpythontools
- python38Packages.persim
- python38Packages.phik
- python38Packages.pims
- python38Packages.pint
- python38Packages.psautohint
- python38Packages.pyalgotrade
- python38Packages.pycm
- python38Packages.pycocotools
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pyspice
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.python-igraph
- python38Packages.pytomlpp
- python38Packages.qcelemental
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.scikit-fuzzy
- python38Packages.scikit-tda
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.skidl
- python38Packages.slicedimage
- spyder (python38Packages.spyder)
- python38Packages.spyder-kernels_0_5
- python38Packages.spyder_3
- python38Packages.tadasets
- python38Packages.ufoprocessor
- python38Packages.vidstab
- python38Packages.wordcloud
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.booleanoperations
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.datasette
- python39Packages.deap
- python39Packages.defcon
- python39Packages.dnachisel
- python39Packages.dufte
- python39Packages.fontmath
- python39Packages.fontparts
- python39Packages.fontpens
- python39Packages.fonttools
- python39Packages.glymur
- python39Packages.gpy
- python39Packages.gpyopt
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.ipydatawidgets
- python39Packages.ipympl
- python39Packages.kmapper
- python39Packages.lightning
- python39Packages.markdown-it-py
- python39Packages.matplotlib
- python39Packages.mdit-py-plugins
- python39Packages.memory_profiler
- python39Packages.mplfinance
- python39Packages.mutatormath
- python39Packages.nbsmoke
- python39Packages.nbval
- python39Packages.osmpythontools
- python39Packages.persim
- python39Packages.pims
- python39Packages.pint
- python39Packages.psautohint
- python39Packages.pyalgotrade
- python39Packages.pycm
- python39Packages.pycocotools
- python39Packages.pymatgen
- python39Packages.pyregion
- python39Packages.pyspice
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.python-igraph
- python39Packages.pytomlpp
- python39Packages.qcelemental
- python39Packages.regional
- python39Packages.ripser
- python39Packages.scapy
- python39Packages.scikit-fuzzy
- python39Packages.scikitimage
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.skidl
- python39Packages.slicedimage
- python39Packages.spyder-kernels_0_5
- python39Packages.spyder_3
- python39Packages.tadasets
- python39Packages.ufoprocessor
- python39Packages.vidstab
- python39Packages.wordcloud
- scfbuild
- tartube
- visidata
- xits-math

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/matplotlib/default.nix:84:0:
```
   |
84 |     description = "Python plotting library, making publication quality plots";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124854` at 20a4f271 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hydrus
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- odpdown
- opentsdb
- pig
- spark

  16 packages failed to build:

- python38Packages.descartes <https://gist.github.com/975240549eb78ce1d13ce5074455627e>
- python38Packages.dftfit <https://gist.github.com/ed519f57ef9472a086aa51b5c4cd5a63>
- python38Packages.lammps-cython <https://gist.github.com/6424bf5796fa187e3073d03ea5d4e385>
- python38Packages.mlxtend <https://gist.github.com/0bcd76f682856398b0ce29a1de3fb308>
- python38Packages.pymatgen-lammps <https://gist.github.com/7d3e4e2aa2fed3c697169ba24f47d3b8>
- python38Packages.sklearn-deap <https://gist.github.com/a5e041f4b086f945c8ba5830b4a8b54f>
- python38Packages.textacy <https://gist.github.com/021d27d46fbb02b45c27b26c77804872>
- python38Packages.trackpy <https://gist.github.com/2deb8f0879197e9ad26b9791f05d7a9e>
- python39Packages.basemap <https://gist.github.com/c11846796ceb007909761b665ab1643c>
- python39Packages.descartes <https://gist.github.com/c0d4a21d7cf5cc191c5d0c740dc27e72>
- python39Packages.geopandas <https://gist.github.com/32c7bc38e767a2b87076bc25ca1cac99>
- python39Packages.mlxtend <https://gist.github.com/a5c1b0a33668de83475a339a2f294fc9>
- python39Packages.osmnx <https://gist.github.com/1c969b055842788d085dd18d6448f13a>
- python39Packages.pymatgen-lammps <https://gist.github.com/6245eb9739fb9fe7f7e208ff20c23346>
- python39Packages.sklearn-deap <https://gist.github.com/77e46d9a2a37d71796b0ba667dcd9af4>
- python39Packages.trackpy <https://gist.github.com/c18d3f9ed2338511eb615bbcf5678fee>

  395 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alloy (alloy5)
- alloy4
- amidst
- antlr
- antlr3 (antlr3_5)
- ...

  165 packages built successfully:

- anki
- ankisyncd
- asciidoc-full-with-plugins
- corrscope
- datasette (python38Packages.datasette)
- deeptools
- evillimiter
- fdroidserver
- flatcam
- flent
- fop
- graph-cli
- igraph
- image-analyzer
- jre8
- liberation-sans-narrow
- liberation_ttf (liberation_ttf_v2)
- mnemosyne
- psrecord
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.booleanoperations
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.dask-image
- python38Packages.deap
- python38Packages.defcon
- python38Packages.dufte
- python38Packages.fipy
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.glymur
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.ipydatawidgets
- python38Packages.ipympl
- python38Packages.kmapper
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.markdown-it-py
- python38Packages.matplotlib
- python38Packages.mdit-py-plugins
- python38Packages.memory_profiler
- python38Packages.mplfinance
- python38Packages.mutatormath
- python38Packages.nbsmoke
- python38Packages.nbval
- python38Packages.osmpythontools
- python38Packages.persim
- python38Packages.phik
- python38Packages.pims
- python38Packages.pint
- python38Packages.psautohint
- python38Packages.pyalgotrade
- python38Packages.pycm
- python38Packages.pycocotools
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pyspice
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.python-csxcad
- python38Packages.python-igraph
- python38Packages.python-openems
- python38Packages.pytomlpp
- python38Packages.qcelemental
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.scikit-bio
- python38Packages.scikit-fuzzy
- python38Packages.scikit-tda
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.skidl
- python38Packages.slicedimage
- python38Packages.spyder-kernels_0_5
- python38Packages.spyder_3
- python38Packages.tadasets
- python38Packages.ufoprocessor
- python38Packages.vidstab
- python38Packages.wordcloud
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.booleanoperations
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.dask-image
- python39Packages.datasette
- python39Packages.deap
- python39Packages.defcon
- python39Packages.dufte
- python39Packages.fipy
- python39Packages.fontmath
- python39Packages.fontparts
- python39Packages.fontpens
- python39Packages.fonttools
- python39Packages.glymur
- python39Packages.gpy
- python39Packages.gpyopt
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.ipydatawidgets
- python39Packages.ipympl
- python39Packages.kmapper
- python39Packages.lightning
- python39Packages.markdown-it-py
- python39Packages.matplotlib
- python39Packages.mdit-py-plugins
- python39Packages.memory_profiler
- python39Packages.mplfinance
- python39Packages.mutatormath
- python39Packages.nbsmoke
- python39Packages.nbval
- python39Packages.osmpythontools
- python39Packages.persim
- python39Packages.pims
- python39Packages.pint
- python39Packages.psautohint
- python39Packages.pyalgotrade
- python39Packages.pycm
- python39Packages.pycocotools
- python39Packages.pymatgen
- python39Packages.pyregion
- python39Packages.pyspice
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.python-csxcad
- python39Packages.python-igraph
- python39Packages.python-openems
- python39Packages.pytomlpp
- python39Packages.qcelemental
- python39Packages.regional
- python39Packages.ripser
- python39Packages.scapy
- python39Packages.scikit-bio
- python39Packages.scikit-fuzzy
- python39Packages.scikitimage
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.skidl
- python39Packages.slicedimage
- python39Packages.spyder-kernels_0_5
- python39Packages.spyder_3
- python39Packages.tadasets
- python39Packages.ufoprocessor
- python39Packages.vidstab
- python39Packages.wordcloud
- scfbuild
- tartube
- visidata
- xits-math

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/matplotlib/default.nix:84:0:
```
   |
84 |     description = "Python plotting library, making publication quality plots";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
