From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ddt: 1.4.1 -> 1.4.2
Date: Fri, 12 Mar 2021 23:30:40 +0000
Message-ID: <116112.c797812785@nixpkgs.nixlore.dev>
In-Reply-To: <116112@nixpkgs.nixlore.dev>
References: <116112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116112#issuecomment-797812785
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116112` at b0494cc3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- mlflow-server
- python38Packages.mlflow
- python38Packages.sunpy
- python39Packages.mlflow

  4 packages failed to build (new failures):

- python38Packages.jupyterlab-git <https://gist.github.com/e81853e48c05d79edcccf5b940c8456c>
- python38Packages.nbdime <https://gist.github.com/a0b5f430ceb03aac6bf53805e6fb2dc2>
- python39Packages.jupyterlab-git <https://gist.github.com/df76e4bb71a86f75b58b91cebf1b88f6>
- python39Packages.nbdime <https://gist.github.com/276c64d7a24792502490f5ca979e4936>

  2 packages skipped due to time constraints:

- apache-airflow
- freecad

  50 packages built successfully:

- agda-pkg <https://gist.github.com/5605c793a8bca3cbff5cb507aedfa50b>
- checkov <https://gist.github.com/4b4a8e7c7f83beb61813e25361c171dc>
- dvc <https://gist.github.com/fbb0181dea36aef5800e30b8294f9f2f>
- dvc-with-remotes <https://gist.github.com/7cfcbef313e61264590f3b933749fbeb>
- fdroidserver <https://gist.github.com/150589969a2f9a047e82cc45586ae0b9>
- git-repo-updater <https://gist.github.com/0ca5977b7b2d0018f1f8cc9954f8bcde>
- git-up <https://gist.github.com/87a83c2ae0139c2b19e0fed387976aae>
- legit <https://gist.github.com/f6819057e0431c96078e74f8ed1f57bf>
- lexicon <https://gist.github.com/675e52b73ae9d86ba67ae913eb0d84c8>
- mathlibtools <https://gist.github.com/60eb0d7be02b0ac857b1d59f0faac145> (python38Packages.mathlibtools)
- octoprint <https://gist.github.com/21692e46e61adad9fa383de8638ccd2b>
- opentimestamps-client <https://gist.github.com/20bf9c3870a384ee4a16eaf1d3ec1bda>
- pantalaimon <https://gist.github.com/4393fdfab91d778a0a721048370585fc>
- portmod <https://gist.github.com/a54f5b4443682112dba373f0e28d5650>
- pubs <https://gist.github.com/4a6dcd48753e19e57891b82644ea01c6>
- python38Packages.GitPython <https://gist.github.com/3b35d15f8845f36b5fc22bf503e9d29c>
- python38Packages.accuweather <https://gist.github.com/363484b6ce92d426ae35c37d0230e243>
- python38Packages.aioresponses <https://gist.github.com/929fe524f318bdc953d5209e2d4e3f3b>
- python38Packages.bandit <https://gist.github.com/68704a035211498e15faae63988733c8>
- python38Packages.cccolutils <https://gist.github.com/5d18adcc807cdb0c08613aa964f24a77>
- python38Packages.ddt <https://gist.github.com/56390e5c22f60e86a287a5225e5e608c>
- python38Packages.git-sweep <https://gist.github.com/3bcdd4e2acccdc03bbf7a326be328a6e>
- python38Packages.opentimestamps <https://gist.github.com/18485dd7c67246b02eeb27efac16f776>
- python38Packages.pyairnow <https://gist.github.com/129a138ff1b8778e38ab88b4a689eb46>
- python38Packages.qiskit <https://gist.github.com/f034fab3b941836922a97c216d930d39>
- python38Packages.qiskit-aer <https://gist.github.com/06e7feb0064c779aeaad8a19244850ce>
- python38Packages.qiskit-aqua <https://gist.github.com/6d8762e47cee0e0dfc6af58c4306962d>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/89bc183a595b0dd40f69832cffd1c29c>
- python38Packages.qiskit-ignis <https://gist.github.com/f742fe2661686aff974d8b411bdcc1dc>
- python38Packages.qiskit-terra <https://gist.github.com/9754ce0fdc7d24fa0f4958e462e033ba>
- python38Packages.stytra <https://gist.github.com/1c4c37a3273caa77590912cddbd13acf>
- python38Packages.zeep <https://gist.github.com/aa9144eeb81db1ce2335531df264b8d6>
- python39Packages.GitPython <https://gist.github.com/eeb7bc9a3b78d78833925af2e231acdd>
- python39Packages.accuweather <https://gist.github.com/691544b8f44e476d26b059b585bb7205>
- python39Packages.aioresponses <https://gist.github.com/871143eabc1e649b8d112878eeb78d38>
- python39Packages.bandit <https://gist.github.com/fe6456a14b196fbeb8b564e9a5891cfe>
- python39Packages.cccolutils <https://gist.github.com/965c33bda8647aadc206d95247d272c3>
- python39Packages.ddt <https://gist.github.com/44501aa1fe197f3bb7571e483170f10c>
- python39Packages.git-sweep <https://gist.github.com/60969055615fcaea9f280e9dc3b6447f>
- python39Packages.opentimestamps <https://gist.github.com/78b4bf5cf8a5e8d9fd16bd411e2d12c6>
- python39Packages.qiskit <https://gist.github.com/89007d699f77552e3d9ed85e2ebfd0f3>
- python39Packages.qiskit-aer <https://gist.github.com/efb845085ec2ad4726c805019398c5a1>
- python39Packages.qiskit-aqua <https://gist.github.com/1e8f8cbb93c778322ff5543e7d482a2e>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/956ef35e4a7c56368b5b4c323af47ad4>
- python39Packages.qiskit-ignis <https://gist.github.com/9d6a83e93a88e155265e4760c3a480cf>
- python39Packages.qiskit-terra <https://gist.github.com/29bfd0ae7e36823f34003412275d7f0d>
- python39Packages.zeep <https://gist.github.com/e06c7aac99ee566e8fc0e1265abd1716>
- snakemake <https://gist.github.com/0085650cd488f8fa62d15c8e9f7c27dd>
- terraform-compliance <https://gist.github.com/7266dda5244078426a06a84de2414a13>
- trufflehog <https://gist.github.com/e79a757df53afef73641d00512dcdf74>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ddt/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 116112` at b0494cc3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- mlflow-server
- python38Packages.mlflow
- python38Packages.sunpy
- python39Packages.mlflow

  14 packages failed to build (new failures):

- python38Packages.jupyterlab-git <https://gist.github.com/adab9d60eace4c0743d2a2628692efe1>
- python38Packages.nbdime <https://gist.github.com/c6b1a6a77a5f1a8ce7ba4d97885b8591>
- python38Packages.qiskit-aer <https://gist.github.com/fa37bcbe07b5dbe2ed521827fe656613>
- python38Packages.qiskit-aqua <https://gist.github.com/f6a42ccac4fd1318711cbc00f46dfe08>
- python38Packages.qiskit-ignis <https://gist.github.com/7251ff86726966aa018753f44162b1e2>
- python38Packages.qiskit-terra <https://gist.github.com/c6426d33c47112c12786876b1a3c3a74>
- python39Packages.jupyterlab-git <https://gist.github.com/b7ebaf83723010ebecaaa465fb1ce857>
- python39Packages.nbdime <https://gist.github.com/a8dafb8f7c00a3f7dd3adf0763ad7434>
- python39Packages.qiskit <https://gist.github.com/48377d9af006d0c63b1265abad769e6f>
- python39Packages.qiskit-aer <https://gist.github.com/028ea520f4a1573837656bc659604a39>
- python39Packages.qiskit-aqua <https://gist.github.com/68d04bd50daf9feda0370b6dd5160e00>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/f471a025981375bef9bfb89fed1fac2f>
- python39Packages.qiskit-ignis <https://gist.github.com/c23b5881e526ca9936ea16666c0a72c7>
- python39Packages.qiskit-terra <https://gist.github.com/c96c52d43473cbfbe8cf8bf3dfd6f82b>

  5 packages skipped due to time constraints:

- apache-airflow
- freecad
- lexicon
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider

  37 packages built successfully:

- agda-pkg <https://gist.github.com/f4a849bd5bafe13d3a582b48f544ad0d>
- checkov <https://gist.github.com/b56afb2e5a985a781c238c32d0a7cb6f>
- dvc <https://gist.github.com/f5fa0f44111b668d88700e7849706b5f>
- dvc-with-remotes <https://gist.github.com/385aea4d982cc7aeb6e56bcce6e34189>
- fdroidserver <https://gist.github.com/7f12ae2b055272ad0080098f46b4c4a5>
- git-repo-updater <https://gist.github.com/c7ea83799bbd1e85678b27b8dd318d54>
- git-up <https://gist.github.com/392e05438e8e7f615befd5d60af1e981>
- legit <https://gist.github.com/56f9889e9599a77a6aae97d88fab8cf5>
- mathlibtools <https://gist.github.com/80295eb78d71a958f5e5e84acc90d524> (python38Packages.mathlibtools)
- octoprint <https://gist.github.com/af17cce901aece6adc14a3681ea90fe0>
- opentimestamps-client <https://gist.github.com/b256ed3fa2d60cf2cdb67f63f71f1097>
- pantalaimon <https://gist.github.com/b01b630e50b7e9fba44f7c847f10f745>
- portmod <https://gist.github.com/e839cbb4d09ded77c6efcced20a55603>
- pubs <https://gist.github.com/5fcb2d41744f819223d930861b11c3ad>
- python38Packages.GitPython <https://gist.github.com/fb836dea11fbe4d8f1dcd2ecf9e8b23b>
- python38Packages.accuweather <https://gist.github.com/fdb1e0c25efbec9d2d796fa02036a6c8>
- python38Packages.aioresponses <https://gist.github.com/9fe019a470cdc67fe2fc23661402ea91>
- python38Packages.bandit <https://gist.github.com/39b37f5dfc59e3cc4e59362fba708acd>
- python38Packages.cccolutils <https://gist.github.com/ce074c03db14eab08c6179368e117e02>
- python38Packages.ddt <https://gist.github.com/fed1e8d3d5ebe2ea3d2e01d07a1a6fc4>
- python38Packages.git-sweep <https://gist.github.com/621728ef05106e246b8bddf634cdfb93>
- python38Packages.opentimestamps <https://gist.github.com/65489ac9368873a7bbd3caab1a234980>
- python38Packages.pyairnow <https://gist.github.com/7f1ad5cfe3850f08922b6ad9ce3a7dd0>
- python38Packages.stytra <https://gist.github.com/86a09d755a150cde2a19c67c37e5e222>
- python38Packages.zeep <https://gist.github.com/90ca3357cfbd050ce8fca45e2cd77420>
- python39Packages.GitPython <https://gist.github.com/be3f271d2e53bf57e217600c06eb59b1>
- python39Packages.accuweather <https://gist.github.com/a99a943ab765df4c63e9e8012003cc7e>
- python39Packages.aioresponses <https://gist.github.com/5e46a1f4bd66e70cc72331d464f0b8d4>
- python39Packages.bandit <https://gist.github.com/bff0292cdfd6d3581e9157ffda7892bf>
- python39Packages.cccolutils <https://gist.github.com/b193b3ced9f43f2105d3a2e129cd3048>
- python39Packages.ddt <https://gist.github.com/2e8620d864899b0d206d2ed39096b7ca>
- python39Packages.git-sweep <https://gist.github.com/797e9c4e0fb0efdfe84a31a6d74133d2>
- python39Packages.opentimestamps <https://gist.github.com/59c67738f8227d7da368ba9458a69dd9>
- python39Packages.zeep <https://gist.github.com/e20a7df3d4abd57fd354edb838a0bfed>
- snakemake <https://gist.github.com/ef4dba85df61aabc8a87f5682e17a348>
- terraform-compliance <https://gist.github.com/9736cd9a742327b95f91f943d6119367>
- trufflehog <https://gist.github.com/2ca6d5487181704d6955171413f62b3f>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ddt/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
