From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages:django_4: 4.0.7 -> 4.1
Date: Tue, 09 Aug 2022 18:49:59 +0000
Message-ID: <185809.c1209754668@nixpkgs.nixlore.dev>
In-Reply-To: <185809@nixpkgs.nixlore.dev>
References: <185809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185809#issuecomment-1209754668
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 185809` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- intensity-normalization
- python310Packages.caffe
- python310Packages.caffeWithCuda
- python310Packages.intensity-normalization
- python310Packages.rl-coach
- python39Packages.intensity-normalization
- python39Packages.rl-coach

  134 packages failed to build and already failed to build on hydra master:

- baserow: plain log <https://termbin.com/uzcn>
- home-assistant-component-tests.environment_canada: log was empty
- moz-phab: log was empty
- napari: log was empty
- python310Packages.aplpy: log was empty
- python310Packages.arviz: log was empty
- python310Packages.asdf: log was empty
- python310Packages.astroquery: log was empty
- python310Packages.batchgenerators: log was empty
- python310Packages.boxx: log was empty
- python310Packages.bpycv: log was empty
- python310Packages.bsuite: log was empty
- python310Packages.casa-formats-io: log was empty
- python310Packages.clifford: log was empty
- python310Packages.dask: log was empty
- python310Packages.dask-gateway: log was empty
- python310Packages.dask-glm: log was empty
- python310Packages.dask-image: log was empty
- python310Packages.dask-jobqueue: log was empty
- python310Packages.dask-ml: log was empty
- python310Packages.dask-mpi: log was empty
- python310Packages.dask-yarn: log was empty
- python310Packages.datashader: log was empty
- python310Packages.devito: log was empty
- python310Packages.distributed: log was empty
- python310Packages.dm-sonnet: log was empty
- python310Packages.dremel3dpy: log was empty
- python310Packages.env-canada: log was empty
- python310Packages.glean-sdk: plain log <https://termbin.com/rufh>
- python310Packages.glymur: log was empty
- python310Packages.handout: log was empty
- python310Packages.ibis-framework: log was empty
- python310Packages.image-match: log was empty
- python310Packages.imagecorruptions: log was empty
- python310Packages.imageio: log was empty
- python310Packages.imgaug: log was empty
- python310Packages.intake: log was empty
- python310Packages.intake-parquet: log was empty
- python310Packages.mask-rcnn: log was empty
- python310Packages.moviepy: log was empty
- python310Packages.napari-console: log was empty
- python310Packages.napari-svg: log was empty
- python310Packages.pims: log was empty
- python310Packages.pyfftw: log was empty
- python310Packages.pymc: log was empty
- python310Packages.pyregion: log was empty
- python310Packages.pytest-astropy: log was empty
- python310Packages.pytest-astropy-header: log was empty
- python310Packages.pyvo: log was empty
- python310Packages.qiskit: log was empty
- python310Packages.qiskit-machine-learning: log was empty
- python310Packages.reproject: log was empty
- python310Packages.rlax: log was empty
- python310Packages.runway-python: log was empty
- python310Packages.scikitimage: log was empty
- python310Packages.slicedimage: log was empty
- python310Packages.sparse: log was empty
- python310Packages.spectral-cube: log was empty
- python310Packages.streamz: log was empty
- python310Packages.stumpy: log was empty
- python310Packages.stytra: log was empty
- python310Packages.sunpy: log was empty
- python310Packages.tensorflow-datasets: log was empty
- python310Packages.tensorly: log was empty
- python310Packages.test-tube: log was empty
- python310Packages.tifffile: log was empty
- python310Packages.zcs: log was empty
- python39Packages.aplpy: log was empty
- python39Packages.arviz: log was empty
- python39Packages.asdf: log was empty
- python39Packages.astroquery: log was empty
- python39Packages.batchgenerators: log was empty
- python39Packages.boxx: log was empty
- python39Packages.bpycv: log was empty
- python39Packages.bsuite: log was empty
- python39Packages.caffe: log was empty
- python39Packages.casa-formats-io: log was empty
- python39Packages.clifford: log was empty
- python39Packages.dask: log was empty
- python39Packages.dask-gateway: log was empty
- python39Packages.dask-glm: log was empty
- python39Packages.dask-image: log was empty
- python39Packages.dask-jobqueue: log was empty
- python39Packages.dask-ml: log was empty
- python39Packages.dask-mpi: log was empty
- python39Packages.dask-yarn: log was empty
- python39Packages.datashader: log was empty
- python39Packages.devito: log was empty
- python39Packages.distributed: log was empty
- python39Packages.dm-sonnet: log was empty
- python39Packages.dremel3dpy: log was empty
- python39Packages.env-canada: log was empty
- python39Packages.glean-sdk: plain log <https://termbin.com/g9d5>
- python39Packages.glymur: log was empty
- python39Packages.handout: log was empty
- python39Packages.ibis-framework: log was empty
- python39Packages.image-match: log was empty
- python39Packages.imagecorruptions: log was empty
- python39Packages.imageio: log was empty
- python39Packages.imgaug: log was empty
- python39Packages.intake: log was empty
- python39Packages.intake-parquet: log was empty
- python39Packages.mask-rcnn: log was empty
- python39Packages.moviepy: log was empty
- python39Packages.napari: log was empty
- python39Packages.napari-console: log was empty
- python39Packages.napari-svg: log was empty
- python39Packages.pims: log was empty
- python39Packages.pyfftw: log was empty
- python39Packages.pymc: log was empty
- python39Packages.pyregion: log was empty
- python39Packages.pytest-astropy: log was empty
- python39Packages.pytest-astropy-header: log was empty
- python39Packages.pyvo: log was empty
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-machine-learning: log was empty
- python39Packages.reproject: log was empty
- python39Packages.rlax: log was empty
- python39Packages.runway-python: log was empty
- python39Packages.scikitimage: log was empty
- python39Packages.slicedimage: log was empty
- python39Packages.sparse: log was empty
- python39Packages.spectral-cube: log was empty
- python39Packages.streamz: log was empty
- python39Packages.stumpy: log was empty
- python39Packages.stytra: log was empty
- python39Packages.sunpy: log was empty
- python39Packages.tensorflow-datasets: log was empty
- python39Packages.tensorly: log was empty
- python39Packages.test-tube: log was empty
- python39Packages.tifffile: log was empty
- python39Packages.zcs: log was empty
- tartube: log was empty
- tartube-yt-dlp: log was empty

  2 packages failed to build and are new build failures:

- (python310Packages.napari): log was empty
- python39Packages.caffeWithCuda: log was empty

82 packages built:

- buildbot (python310Packages.buildbot)
- buildbot-full (python310Packages.buildbot-full)
- buildbot-ui (python310Packages.buildbot-ui)
- buildbot-worker (python310Packages.buildbot-worker)
- chia
- conan
- deja-dup
- duplicity
- duply
- dvc
- dvc-with-remotes
- executor (python310Packages.executor)
- gnome-keysign
- grab-site
- healthchecks
- jenkins-job-builder (python310Packages.jenkins-job-builder)
- maestral (python310Packages.maestral)
- maestral-gui
- magic-wormhole (python310Packages.magic-wormhole)
- mozillavpn
- netbox
- paperless-ngx
- picard
- portmod
- python310Packages.asn1tools
- python310Packages.autobahn
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.daphne
- python310Packages.diskcache
- python310Packages.django-js-asset
- python310Packages.django-mptt
- python310Packages.django_4
- python310Packages.dvc-data
- python310Packages.eth-account
- python310Packages.eth-keyfile
- python310Packages.eth-keys
- python310Packages.fasteners
- python310Packages.glean-parser
- python310Packages.labgrid
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.magic-wormhole-transit-relay
- python310Packages.oslo-concurrency
- python310Packages.scancode-toolkit
- python310Packages.subunit2sql
- python310Packages.tempest
- update-dotdee (python310Packages.update-dotdee)
- python310Packages.zarr
- python39Packages.asn1tools
- python39Packages.autobahn
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.buildbot-worker
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.diskcache
- python39Packages.django-js-asset
- python39Packages.django-mptt
- python39Packages.django_4
- python39Packages.dvc-data
- python39Packages.eth-account
- python39Packages.eth-keyfile
- python39Packages.eth-keys
- python39Packages.executor
- python39Packages.fasteners
- python39Packages.glean-parser
- python39Packages.jenkins-job-builder
- python39Packages.labgrid
- python39Packages.maestral
- python39Packages.magic-wormhole
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.magic-wormhole-transit-relay
- python39Packages.oslo-concurrency
- python39Packages.scancode-toolkit
- python39Packages.subunit2sql
- python39Packages.tempest
- python39Packages.update-dotdee
- python39Packages.zarr
- rotate-backups
- tahoe-lafs

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

baserow:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-boto3-1.24.42

Near pkgs/servers/baserow/default.nix:128:3:
```
    |
128 |   checkInputs = [
    |   ^
```
Near pkgs/servers/baserow/default.nix:92:3:
```
   |
92 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: unused-argument
Unused argument: `django`.
Near pkgs/servers/baserow/default.nix:21:3:
```
   |
21 | , django
   |   ^
```
warning: unused-argument
Unused argument: `cryptography`.
Near pkgs/servers/baserow/default.nix:23:3:
```
   |
23 | , cryptography
   |   ^
```
warning: unused-argument
Unused argument: `websockets`.
Near pkgs/servers/baserow/default.nix:27:3:
```
   |
27 | , websockets
   |   ^
```
warning: unused-argument
Unused argument: `asgiref`.
Near pkgs/servers/baserow/default.nix:28:3:
```
   |
28 | , asgiref
   |   ^
```
warning: unused-argument
Unused argument: `celery`.
Near pkgs/servers/baserow/default.nix:33:3:
```
   |
33 | , celery
   |   ^
```
buildbot-full:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

buildbot-ui:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

conan:

got build log for '/nix/store/yrr6n8bmzv4jk8y9m2dij63zs5szcay9-conan-1.49.0' from 'daemon'
When evaluating attribute ‘conan’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.11, <6.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:88:
```
   |
88 |     description = "Decentralized and portable C/C++ package manager";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

duplicity:

got build log for '/nix/store/70v7zyqshfhmpwq33a28bd4mzig3yby2-duplicity-0.8.23' from 'daemon'
When evaluating attribute ‘duplicity’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/backup/duplicity/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
duply:

got build log for '/nix/store/c3mn0djrdm95acp553ap3b7cxrccd65s-duply-2.4' from 'daemon'
When evaluating attribute ‘duply’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/duply/default.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

dvc:

got build log for '/nix/store/bnjd8nzs32ixmg70x8c8vf124mhf6gsm-dvc-2.17.0' from 'daemon'
When evaluating attribute ‘dvc’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/dvc/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
dvc-with-remotes:

got build log for '/nix/store/ajpil07ncp4jxby278wvhkn8aibi8mdc-dvc-2.17.0' from 'daemon'
When evaluating attribute ‘dvc-with-remotes’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/dvc/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
home-assistant-component-tests.environment_canada:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
jenkins-job-builder:

got build log for '/nix/store/swswvki0p4x2v5mgqv7zfwxl0f8f0nxk-python3.10-jenkins-job-builder-4.1.0' from 'daemon'
When evaluating attribute ‘jenkins-job-builder’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.10.0,<6' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/jenkins-job-builder/default.nix:32:
```
   |
32 |     description = "Jenkins Job Builder is a system for configuring Jenkins jobs using simple YAML files stored in Git";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

portmod:

got build log for '/nix/store/a658d0bfyj40jhv7c39b59y55vj220p0-portmod-2.1.0' from 'daemon'
When evaluating attribute ‘portmod’:
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/games/portmod/default.nix:1:8:
```
  |
1 | { lib, callPackage, python3Packages, fetchFromGitLab, cacert
  |        ^
```
warning: unused-argument
Unused argument: `perlPackages`.
Near pkgs/games/portmod/default.nix:2:34:
```
  |
2 | , rustPlatform, bubblewrap, git, perlPackages, imagemagick, fetchurl, fetchzip
  |                                  ^
```
warning: unused-argument
Unused argument: `fetchurl`.
Near pkgs/games/portmod/default.nix:2:61:
```
  |
2 | , rustPlatform, bubblewrap, git, perlPackages, imagemagick, fetchurl, fetchzip
  |                                                             ^
```
warning: unused-argument
Unused argument: `fetchzip`.
Near pkgs/games/portmod/default.nix:2:71:
```
  |
2 | , rustPlatform, bubblewrap, git, perlPackages, imagemagick, fetchurl, fetchzip
  |                                                                       ^
```
warning: unused-argument
Unused argument: `jre`.
Near pkgs/games/portmod/default.nix:3:3:
```
  |
3 | , jre, makeWrapper, tr-patcher, tes3cmd, openmw }:
  |   ^
```
warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/games/portmod/default.nix:3:8:
```
  |
3 | , jre, makeWrapper, tr-patcher, tes3cmd, openmw }:
  |        ^
```
python310Packages.aplpy:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/aplpy/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.arviz:

warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/arviz/default.nix:11:3:
```
   |
11 | , pytest
   |   ^
```
warning: unused-argument
Unused argument: `typing-extensions`.
Near pkgs/development/python-modules/arviz/default.nix:17:3:
```
   |
17 | , typing-extensions
   |   ^
```
python310Packages.bpycv:

warning: unused-argument
Unused argument: `fetchurl`.
Near pkgs/development/python-modules/bpycv/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
warning: unused-argument
Unused argument: `writeText`.
Near pkgs/development/python-modules/bpycv/default.nix:6:3:
```
  |
6 | , writeText
  |   ^
```
python310Packages.daphne:

got build log for '/nix/store/rysxq3yc28c91lnjwy0j5cin4p59iwg0-python3.10-daphne-3.0.2' from 'daemon'
When evaluating attribute ‘python310Packages.daphne’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/daphne/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.dask-glm:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-sparse-0.13.0

Near pkgs/development/python-modules/dask-glm/default.nix:41:3:
```
   |
41 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/dask-glm/default.nix:32:3:
```
   |
32 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python310Packages.dask:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/dask/default.nix:9:3:
```
  |
9 | , fetchpatch
  |   ^
```
python310Packages.dask-yarn:

warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/dask-yarn/default.nix:6:3:
```
  |
6 | , pythonOlder
  |   ^
```
python310Packages.django_4:

got build log for '/nix/store/sax65v5pkxjza8schx1s5k74qbnhy8jj-python3.10-Django-4.1' from 'daemon'
When evaluating attribute ‘python310Packages.django_4’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-asgiref-3.5.2

Near pkgs/development/python-modules/django/4.nix:74:3:
```
   |
74 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/django/4.nix:63:3:
```
   |
63 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/4.nix:105:
```
    |
105 |     description = "A high-level Python Web framework that encourages rapid development and clean, pragmatic design.";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.fasteners:

got build log for '/nix/store/51kfhcwsmz01kx1psl8v7x0j5n2kc2qk-python3.10-fasteners-0.17.3' from 'daemon'
When evaluating attribute ‘python310Packages.fasteners’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/fasteners/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.glean-parser:

got build log for '/nix/store/i9ahzc3xpzbqvaqmvfgays54fkr6r6fi-python3.10-glean-parser-6.1.2' from 'daemon'
When evaluating attribute ‘python310Packages.glean-parser’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/glean-parser/default.nix:72:5:
```
   |
72 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.glean-sdk:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/glean-sdk/default.nix:66:5:
```
   |
66 |     maintainers = [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.handout:

warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/handout/default.nix:18:5:
```
   |
18 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python310Packages.imageio:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/imageio/default.nix:68:5:
```
   |
68 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.imgaug:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- opencv-3.4.15

Near pkgs/development/python-modules/imgaug/default.nix:46:3:
```
   |
46 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/imgaug/default.nix:35:3:
```
   |
35 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python310Packages.intake:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-msgpack-1.0.4

Near pkgs/development/python-modules/intake/default.nix:52:3:
```
   |
52 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/intake/default.nix:41:3:
```
   |
41 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: unused-argument
Unused argument: `numpy`.
Near pkgs/development/python-modules/intake/default.nix:14:3:
```
   |
14 | , numpy
   |   ^
```
python310Packages.intake-parquet:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/intake-parquet/default.nix:39:
```
   |
39 |     description = "Parquet plugin for Intake";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.magic-wormhole-mailbox-server:

got build log for '/nix/store/dfh7ij443y2aa5fyy7jh77hpkzqxcc3p-python3.10-magic-wormhole-mailbox-server-0.4.1' from 'daemon'
When evaluating attribute ‘python310Packages.magic-wormhole-mailbox-server’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-twisted-22.4.0

Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:31:3:
```
   |
31 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:23:3:
```
   |
23 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: unused-argument
Unused argument: `pyopenssl`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:7:3:
```
  |
7 | , pyopenssl
  |   ^
```
warning: unused-argument
Unused argument: `service-identity`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:8:3:
```
  |
8 | , service-identity
  |   ^
```
python310Packages.magic-wormhole-transit-relay:

got build log for '/nix/store/0jrd2751w3ka3b3i6qw5hk3lgjrv1brq-python3.10-magic-wormhole-transit-relay-0.2.1' from 'daemon'
When evaluating attribute ‘python310Packages.magic-wormhole-transit-relay’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-twisted-22.4.0

Near pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix:20:3:
```
   |
20 |   checkInputs = [ mock twisted ];
   |   ^
```
Near pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix:18:3:
```
   |
18 |   propagatedBuildInputs = [ autobahn twisted ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python310Packages.moviepy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/moviepy/default.nix:62:5:
```
   |
62 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/moviepy/default.nix:59:
```
   |
59 |     description = "Video editing with Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.napari-svg:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/napari-svg/default.nix:25:
```
   |
25 |     description = "A plugin for writing svg files from napari";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.oslo-concurrency:

got build log for '/nix/store/jpcxm8c4f8k9h8fakcnv7w54zj2hkqm5-python3.10-oslo-concurrency-5.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.oslo-concurrency’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/true' doesn't match anything in file 'oslo_concurrency/tests/unit/test_processutils.py'
Near pkgs/development/python-modules/oslo-concurrency/default.nix:67:
```
   |
67 |     description = "Oslo Concurrency library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.pytest-astropy:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pytest-astropy/default.nix:50:
```
   |
50 |     description = "Meta-package containing dependencies for testing";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.qiskit-machine-learning:

warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/qiskit-machine-learning/default.nix:3:3:
```
  |
3 | , pythonAtLeast
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/qiskit-machine-learning/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.scancode-toolkit:

got build log for '/nix/store/8abvphw76mj1j972s547kh39ldmy6q7r-python3.10-scancode-toolkit-31.0.0b4' from 'daemon'
When evaluating attribute ‘python310Packages.scancode-toolkit’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pluggy >= 0.12.0, < 1.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'license_expression >= 21.6.14' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'intbitset >= 2.3.0,  < 3.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.spectral-cube:

warning: unused-argument
Unused argument: `astropy-helpers`.
Near pkgs/development/python-modules/spectral-cube/default.nix:14:3:
```
   |
14 | , astropy-helpers
   |   ^
```
python310Packages.zarr:

got build log for '/nix/store/8k8py938bc2x8cm5yr1gb1ryas3q7628-python3.10-zarr-2.12.0' from 'daemon'
When evaluating attribute ‘python310Packages.zarr’:
warning: python-explicit-check-phase
Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/zarr/default.nix:38:3:
```
   |
38 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md

python39Packages.aplpy:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/aplpy/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.arviz:

warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/arviz/default.nix:11:3:
```
   |
11 | , pytest
   |   ^
```
warning: unused-argument
Unused argument: `typing-extensions`.
Near pkgs/development/python-modules/arviz/default.nix:17:3:
```
   |
17 | , typing-extensions
   |   ^
```
python39Packages.bpycv:

warning: unused-argument
Unused argument: `fetchurl`.
Near pkgs/development/python-modules/bpycv/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
warning: unused-argument
Unused argument: `writeText`.
Near pkgs/development/python-modules/bpycv/default.nix:6:3:
```
  |
6 | , writeText
  |   ^
```
python39Packages.buildbot-full:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

got build log for '/nix/store/q6kpj7dv2sn709bzqghggf6xmfms072z-python3.9-buildbot-with-plugins-3.5.0' from 'daemon'
When evaluating attribute ‘python39Packages.buildbot-full’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:17:5:
```
   |
17 |     doCheck = false;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: license-missing
Package is missing a license.

Near pkgs/development/python-modules/buildbot/default.nix:17:5:
```
   |
17 |     doCheck = false;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/buildbot/default.nix:13:
```
   |
13 |     inherit (package) version;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.buildbot:

got build log for '/nix/store/jdp0zyh80lls4dhp1cirl0khipxr8wl3-python3.9-buildbot-3.5.0' from 'daemon'
When evaluating attribute ‘python39Packages.buildbot’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/default.nix:116:7:
```
    |
116 |       license = licenses.gpl2;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.buildbot-ui:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

got build log for '/nix/store/rgda6aziw9i47s09qs4l5y88jzzf5460-python3.9-buildbot-with-plugins-3.5.0' from 'daemon'
When evaluating attribute ‘python39Packages.buildbot-ui’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:17:5:
```
   |
17 |     doCheck = false;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: license-missing
Package is missing a license.

Near pkgs/development/python-modules/buildbot/default.nix:17:5:
```
   |
17 |     doCheck = false;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/buildbot/default.nix:13:
```
   |
13 |     inherit (package) version;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.buildbot-worker:

got build log for '/nix/store/b83x17izjysy9vlidl6c1nk67lnm2c29-python3.9-buildbot-worker-3.5.0' from 'daemon'
When evaluating attribute ‘python39Packages.buildbot-worker’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/worker.nix:64:5:
```
   |
64 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.daphne:

got build log for '/nix/store/j0bk8vibwsx64wkbp77d0sjigrs2z4nx-python3.9-daphne-3.0.2' from 'daemon'
When evaluating attribute ‘python39Packages.daphne’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/daphne/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.dask-glm:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-sparse-0.13.0

Near pkgs/development/python-modules/dask-glm/default.nix:41:3:
```
   |
41 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/dask-glm/default.nix:32:3:
```
   |
32 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.dask:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/dask/default.nix:9:3:
```
  |
9 | , fetchpatch
  |   ^
```
python39Packages.dask-yarn:

warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/dask-yarn/default.nix:6:3:
```
  |
6 | , pythonOlder
  |   ^
```
python39Packages.django_4:

got build log for '/nix/store/qdk50bwc9kfgshb49aaw5vs38bzkyihj-python3.9-Django-4.1' from 'daemon'
When evaluating attribute ‘python39Packages.django_4’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-asgiref-3.5.2

Near pkgs/development/python-modules/django/4.nix:74:3:
```
   |
74 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/django/4.nix:63:3:
```
   |
63 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/4.nix:105:
```
    |
105 |     description = "A high-level Python Web framework that encourages rapid development and clean, pragmatic design.";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.fasteners:

got build log for '/nix/store/rb9bqy9zq2cy01g0wdzcp7p96z7bfgxk-python3.9-fasteners-0.17.3' from 'daemon'
When evaluating attribute ‘python39Packages.fasteners’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/fasteners/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.glean-parser:

got build log for '/nix/store/c15jgs7vl9q69h06dbizfanzzhyhrxxb-python3.9-glean-parser-6.1.2' from 'daemon'
When evaluating attribute ‘python39Packages.glean-parser’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/glean-parser/default.nix:72:5:
```
   |
72 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.glean-sdk:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/glean-sdk/default.nix:66:5:
```
   |
66 |     maintainers = [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.handout:

warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/handout/default.nix:18:5:
```
   |
18 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.imageio:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/imageio/default.nix:68:5:
```
   |
68 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.imgaug:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- opencv-3.4.15

Near pkgs/development/python-modules/imgaug/default.nix:46:3:
```
   |
46 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/imgaug/default.nix:35:3:
```
   |
35 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.intake:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-msgpack-1.0.4

Near pkgs/development/python-modules/intake/default.nix:52:3:
```
   |
52 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/intake/default.nix:41:3:
```
   |
41 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: unused-argument
Unused argument: `numpy`.
Near pkgs/development/python-modules/intake/default.nix:14:3:
```
   |
14 | , numpy
   |   ^
```
python39Packages.intake-parquet:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/intake-parquet/default.nix:39:
```
   |
39 |     description = "Parquet plugin for Intake";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.jenkins-job-builder:

got build log for '/nix/store/yy0ywd726dy8dcyr9rcbzyl4jn1k8pbk-python3.9-jenkins-job-builder-4.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.jenkins-job-builder’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jenkins-job-builder/default.nix:35:5:
```
   |
35 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.10.0,<6' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/jenkins-job-builder/default.nix:32:
```
   |
32 |     description = "Jenkins Job Builder is a system for configuring Jenkins jobs using simple YAML files stored in Git";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.magic-wormhole:

got build log for '/nix/store/s94n18ik6gmia2ydr45gvncims8wrzgl-python3.9-magic-wormhole-0.12.0' from 'daemon'
When evaluating attribute ‘python39Packages.magic-wormhole’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-twisted-22.4.0

Near pkgs/development/python-modules/magic-wormhole/default.nix:48:3:
```
   |
48 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/magic-wormhole/default.nix:32:3:
```
   |
32 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.magic-wormhole-mailbox-server:

got build log for '/nix/store/gd51w46s3sdc30xx987k6d27s0asidwr-python3.9-magic-wormhole-mailbox-server-0.4.1' from 'daemon'
When evaluating attribute ‘python39Packages.magic-wormhole-mailbox-server’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-twisted-22.4.0

Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:31:3:
```
   |
31 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:23:3:
```
   |
23 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
warning: unused-argument
Unused argument: `pyopenssl`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:7:3:
```
  |
7 | , pyopenssl
  |   ^
```
warning: unused-argument
Unused argument: `service-identity`.
Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:8:3:
```
  |
8 | , service-identity
  |   ^
```
python39Packages.magic-wormhole-transit-relay:

got build log for '/nix/store/5sci1knjhy9flw20xw5sasg0mblphiak-python3.9-magic-wormhole-transit-relay-0.2.1' from 'daemon'
When evaluating attribute ‘python39Packages.magic-wormhole-transit-relay’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-twisted-22.4.0

Near pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix:20:3:
```
   |
20 |   checkInputs = [ mock twisted ];
   |   ^
```
Near pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix:18:3:
```
   |
18 |   propagatedBuildInputs = [ autobahn twisted ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.moviepy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/moviepy/default.nix:62:5:
```
   |
62 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/moviepy/default.nix:59:
```
   |
59 |     description = "Video editing with Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.napari:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/napari/default.nix:79:
```
   |
79 |     description = "A fast, interactive, multi-dimensional image viewer for python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.napari-svg:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/napari-svg/default.nix:25:
```
   |
25 |     description = "A plugin for writing svg files from napari";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.oslo-concurrency:

got build log for '/nix/store/s2zgyl31yf2d30cqrg8aay0w7j86bfsq-python3.9-oslo-concurrency-5.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.oslo-concurrency’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/true' doesn't match anything in file 'oslo_concurrency/tests/unit/test_processutils.py'
Near pkgs/development/python-modules/oslo-concurrency/default.nix:67:
```
   |
67 |     description = "Oslo Concurrency library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.pytest-astropy:

warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pytest-astropy/default.nix:50:
```
   |
50 |     description = "Meta-package containing dependencies for testing";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.qiskit-machine-learning:

warning: unused-argument
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/qiskit-machine-learning/default.nix:3:3:
```
  |
3 | , pythonAtLeast
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/qiskit-machine-learning/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.scancode-toolkit:

got build log for '/nix/store/pp4xj3d1yy0l8i3qrafc1al21s71r8vm-python3.9-scancode-toolkit-31.0.0b4' from 'daemon'
When evaluating attribute ‘python39Packages.scancode-toolkit’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pluggy >= 0.12.0, < 1.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'license_expression >= 21.6.14' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'intbitset >= 2.3.0,  < 3.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.spectral-cube:

warning: unused-argument
Unused argument: `astropy-helpers`.
Near pkgs/development/python-modules/spectral-cube/default.nix:14:3:
```
   |
14 | , astropy-helpers
   |   ^
```
python39Packages.zarr:

got build log for '/nix/store/ka1c8hi9ljsfvi23kxnxcb0z449sfq5h-python3.9-zarr-2.12.0' from 'daemon'
When evaluating attribute ‘python39Packages.zarr’:
warning: python-explicit-check-phase
Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/zarr/default.nix:38:3:
```
   |
38 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
