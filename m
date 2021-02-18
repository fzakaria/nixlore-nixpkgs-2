From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.papermill: 2.2.2 -> 2.3.2
Date: Thu, 18 Feb 2021 13:38:21 +0000
Message-ID: <112687.c781349567@nixpkgs.nixlore.dev>
In-Reply-To: <112687@nixpkgs.nixlore.dev>
References: <112687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112687#issuecomment-781349567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112687` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

17 packages marked as broken and skipped:

- ihaskell
- python37Packages.dftfit
- python37Packages.optuna
- python37Packages.pymatgen-lammps
- python37Packages.skein
- python38Packages.dftfit
- python38Packages.optuna
- python38Packages.pymatgen-lammps
- python38Packages.skein
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- python39Packages.skein

  5 packages failed to build and already failed to build on hydra master:

- ansible-lint: plain log <https://termbin.com/j0p1>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/559680e0eb8188176ce6414ed3494950/raw/index.html>
- (python38Packages.ansible-lint): log was empty
- python37Packages.ansible-lint: plain log <https://termbin.com/ocmt>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/5fcd8f9d3f3e701630597d402da0aa57/raw/index.html>
- python37Packages.lammps-cython: plain log <https://termbin.com/ag5q>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/aac11b5356e42801f04bf56a8091f3e1/raw/index.html>
- python38Packages.lammps-cython: plain log <https://termbin.com/uqzv>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/99060f30dd754b19cee5146cfa1acc26/raw/index.html>

  6 packages failed to build and are new build failures:

- python37Packages.jupyterlab-git: log was empty
- python37Packages.nbdime: log https://termbin.com/7tfx7 <https://termbin.com/7tfx7>
- python38Packages.jupyterlab-git: log was empty
- python38Packages.nbdime: log https://termbin.com/0n9v <https://termbin.com/0n9v>
- python39Packages.jupyterlab-git: log was empty
- python39Packages.nbdime: log https://termbin.com/0oba <https://termbin.com/0oba>

180 packages built:

- cq-editor
- deeptools
- jupyter
- nbstripout
- piston-cli
- python37Packages.Nikola
- python37Packages.Pweave
- python37Packages.ansible-kernel
- python37Packages.batchspawner
- python37Packages.catboost
- python37Packages.chart-studio
- python37Packages.colorcet
- python37Packages.cufflinks
- python37Packages.dash
- python37Packages.datashader
- python37Packages.dockerspawner
- python37Packages.holoviews
- python37Packages.hvplot
- python37Packages.intake
- python37Packages.ipydatawidgets
- python37Packages.ipympl
- python37Packages.ipyvue
- python37Packages.ipyvuetify
- python37Packages.ipywidgets
- python37Packages.jupyter
- python37Packages.jupyter-sphinx
- python37Packages.jupyterhub
- python37Packages.jupyterhub-ldapauthenticator
- python37Packages.jupyterhub-systemdspawner
- python37Packages.jupyterhub-tmpauthenticator
- python37Packages.jupyterlab
- python37Packages.jupyterlab_launcher
- python37Packages.jupyterlab_server
- python37Packages.jupytext
- python37Packages.kmapper
- python37Packages.lightparam
- python37Packages.livelossplot
- python37Packages.modeled
- python37Packages.moretools
- python37Packages.myfitnesspal
- python37Packages.nbclient
- python37Packages.nbconflux
- python37Packages.nbconvert
- python37Packages.nbformat
- python37Packages.nbmerge
- python37Packages.nbsmoke
- python37Packages.nbsphinx
- python37Packages.nbval
- python37Packages.nix-kernel
- python37Packages.notebook
- python37Packages.notedown
- python37Packages.oauthenticator
- python37Packages.onnx
- python37Packages.papermill
- python37Packages.perfplot
- python37Packages.phik
- python37Packages.plotly
- python37Packages.pymatgen
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ibmq-provider
- python37Packages.qiskit-ignis
- python37Packages.qiskit-terra
- python37Packages.rich
- python37Packages.robotframework-tools
- python37Packages.runway-python
- python37Packages.spyder
- python37Packages.spyder_3
- python37Packages.stytra
- python37Packages.sumo
- python37Packages.vega
- python37Packages.widgetsnbextension
- python37Packages.zetup
- python38Packages.Nikola
- python38Packages.Pweave
- python38Packages.ansible-kernel
- python38Packages.batchspawner
- python38Packages.catboost
- python38Packages.chart-studio
- python38Packages.colorcet
- python38Packages.cufflinks
- python38Packages.dash
- python38Packages.datashader
- python38Packages.dockerspawner
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.ipydatawidgets
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.jupyterlab
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.kmapper
- python38Packages.lightparam
- python38Packages.livelossplot
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.myfitnesspal
- python38Packages.nbclient
- python38Packages.nbconflux
- python38Packages.nbconvert
- python38Packages.nbformat
- python38Packages.nbmerge
- python38Packages.nbsmoke
- python38Packages.nbsphinx
- python38Packages.nbval
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.onnx
- python38Packages.papermill
- python38Packages.perfplot
- python38Packages.phik
- python38Packages.plotly
- python38Packages.pymatgen
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.rich
- python38Packages.robotframework-tools
- python38Packages.runway-python
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- python38Packages.stytra
- python38Packages.sumo
- python38Packages.vega
- python38Packages.widgetsnbextension
- python38Packages.zetup
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.chart-studio
- python39Packages.dash
- python39Packages.ipympl
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyterlab
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.livelossplot
- python39Packages.modeled
- python39Packages.moretools
- python39Packages.nbclient
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbformat
- python39Packages.nbmerge
- python39Packages.nbsphinx
- python39Packages.nbval
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.onnx
- python39Packages.papermill
- python39Packages.plotly
- python39Packages.robotframework-tools
- python39Packages.widgetsnbextension
- python39Packages.zetup
- snakemake
- theharvester

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

jupyter:

Unused argument: `jupyter`.
Near pkgs/development/python-modules/notebook/default.nix:15:3:
```
   |
15 | , jupyter
   |   ^
```
python37Packages.ansible-kernel:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.catboost:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/catboost/default.nix:25:5:
```
   |
25 |     ./nix-support.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/catboost/default.nix:26:5:
```
   |
26 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.datashader:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-pandas-1.1.5

Near pkgs/development/python-modules/datashader/default.nix:68:3:
```
   |
68 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/datashader/default.nix:47:3:
```
   |
47 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python37Packages.holoviews:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.jupyterhub-ldapauthenticator:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.jupyterhub-systemdspawner:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.jupyterlab_launcher:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.jupyterlab:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.jupyterlab_server:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/jupyterlab_server/default.nix:29:3:
```
   |
29 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.jupyter:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jupyter/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.jupyter-sphinx:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jupyter-sphinx/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.jupytext:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/jupytext/default.nix:34:3:
```
   |
34 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.lightparam:

Unused argument: `pkgs`.
Near pkgs/development/python-modules/lightparam/default.nix:1:8:
```
  |
1 | { lib, pkgs, buildPythonPackage, fetchFromGitHub, isPy3k
  |        ^
```
python37Packages.moretools:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/moretools/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.nbclient:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/nbclient/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.nbdime:

Unused argument: `callPackage`.
Near pkgs/development/python-modules/nbdime/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, callPackage, isPy3k
  |                                       ^
```
python37Packages.nbformat:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.nbmerge:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/nbmerge/default.nix:32:5:
```
   |
32 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.nbsphinx:

Unused argument: `python`.
Near pkgs/development/python-modules/nbsphinx/default.nix:10:3:
```
   |
10 | , python
   |   ^
```
python37Packages.nbval:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-pytest-6.1.2

Near pkgs/development/python-modules/nbval/default.nix:25:3:
```
   |
25 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/nbval/default.nix:34:3:
```
   |
34 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python37Packages.notebook:

Unused argument: `jupyter`.
Near pkgs/development/python-modules/notebook/default.nix:15:3:
```
   |
15 | , jupyter
   |   ^
```
python37Packages.notedown:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.onnx:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/onnx/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
python37Packages.papermill:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.phik:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.plotly:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/plotly/default.nix:33:3:
```
   |
33 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.Pweave:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pweave/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.qiskit-aer:

Unused argument: `conan`.
Near pkgs/development/python-modules/qiskit-aer/default.nix:9:3:
```
  |
9 | , conan
  |   ^
```
python37Packages.robotframework-tools:

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/robotframework-tools/default.nix:4:3:
```
  |
4 | , isPy3k
  |   ^
```
python37Packages.spyder:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.stytra:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/stytra/default.nix:82:5:
```
   |
82 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.widgetsnbextension:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.zetup:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/zetup/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.ansible-kernel:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.catboost:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/catboost/default.nix:25:5:
```
   |
25 |     ./nix-support.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/catboost/default.nix:26:5:
```
   |
26 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python38Packages.datashader:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pandas-1.1.5

Near pkgs/development/python-modules/datashader/default.nix:68:3:
```
   |
68 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/datashader/default.nix:47:3:
```
   |
47 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python38Packages.holoviews:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.jupyterhub-ldapauthenticator:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.jupyterhub-systemdspawner:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.jupyterlab_launcher:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.jupyterlab:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.jupyterlab_server:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/jupyterlab_server/default.nix:29:3:
```
   |
29 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.jupyter:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jupyter/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.jupyter-sphinx:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jupyter-sphinx/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.jupytext:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/jupytext/default.nix:34:3:
```
   |
34 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.lightparam:

Unused argument: `pkgs`.
Near pkgs/development/python-modules/lightparam/default.nix:1:8:
```
  |
1 | { lib, pkgs, buildPythonPackage, fetchFromGitHub, isPy3k
  |        ^
```
python38Packages.moretools:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/moretools/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.nbclient:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/nbclient/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.nbdime:

Unused argument: `callPackage`.
Near pkgs/development/python-modules/nbdime/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, callPackage, isPy3k
  |                                       ^
```
python38Packages.nbformat:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.nbmerge:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/nbmerge/default.nix:32:5:
```
   |
32 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.nbsphinx:

Unused argument: `python`.
Near pkgs/development/python-modules/nbsphinx/default.nix:10:3:
```
   |
10 | , python
   |   ^
```
python38Packages.nbval:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pytest-6.1.2

Near pkgs/development/python-modules/nbval/default.nix:25:3:
```
   |
25 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/nbval/default.nix:34:3:
```
   |
34 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python38Packages.notebook:

Unused argument: `jupyter`.
Near pkgs/development/python-modules/notebook/default.nix:15:3:
```
   |
15 | , jupyter
   |   ^
```
python38Packages.notedown:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.onnx:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/onnx/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
python38Packages.papermill:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.phik:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.plotly:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/plotly/default.nix:33:3:
```
   |
33 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.Pweave:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pweave/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.qiskit-aer:

Unused argument: `conan`.
Near pkgs/development/python-modules/qiskit-aer/default.nix:9:3:
```
  |
9 | , conan
  |   ^
```
python38Packages.robotframework-tools:

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/robotframework-tools/default.nix:4:3:
```
  |
4 | , isPy3k
  |   ^
```
python38Packages.stytra:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/stytra/default.nix:82:5:
```
   |
82 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.widgetsnbextension:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.zetup:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/zetup/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.jupyterlab_launcher:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.jupyterlab:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.jupyterlab_server:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/jupyterlab_server/default.nix:29:3:
```
   |
29 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.jupyter:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jupyter/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.jupyter-sphinx:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jupyter-sphinx/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.jupytext:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/jupytext/default.nix:34:3:
```
   |
34 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.lightparam:

Unused argument: `pkgs`.
Near pkgs/development/python-modules/lightparam/default.nix:1:8:
```
  |
1 | { lib, pkgs, buildPythonPackage, fetchFromGitHub, isPy3k
  |        ^
```
python39Packages.moretools:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/moretools/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.nbclient:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/nbclient/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.nbdime:

Unused argument: `callPackage`.
Near pkgs/development/python-modules/nbdime/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, callPackage, isPy3k
  |                                       ^
```
python39Packages.nbformat:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.nbmerge:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/nbmerge/default.nix:32:5:
```
   |
32 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.nbsphinx:

Unused argument: `python`.
Near pkgs/development/python-modules/nbsphinx/default.nix:10:3:
```
   |
10 | , python
   |   ^
```
python39Packages.nbval:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pytest-6.1.2

Near pkgs/development/python-modules/nbval/default.nix:25:3:
```
   |
25 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/nbval/default.nix:34:3:
```
   |
34 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.notebook:

Unused argument: `jupyter`.
Near pkgs/development/python-modules/notebook/default.nix:15:3:
```
   |
15 | , jupyter
   |   ^
```
python39Packages.notedown:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.onnx:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/onnx/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
python39Packages.papermill:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.plotly:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/plotly/default.nix:33:3:
```
   |
33 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.Pweave:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pweave/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.robotframework-tools:

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/robotframework-tools/default.nix:4:3:
```
  |
4 | , isPy3k
  |   ^
```
python39Packages.widgetsnbextension:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.zetup:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/zetup/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
