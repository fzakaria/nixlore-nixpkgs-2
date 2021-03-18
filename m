From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.29 -> 1.19.30
Date: Thu, 18 Mar 2021 16:23:13 +0000
Message-ID: <116752.c802064923@nixpkgs.nixlore.dev>
In-Reply-To: <116752@nixpkgs.nixlore.dev>
References: <116752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116752#issuecomment-802064923
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116752` at f751465f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.cartopy
- python38Packages.flower
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.cartopy
- python39Packages.flower
- python39Packages.geopandas
- python39Packages.osmnx

  9 packages skipped due to time constraints:

- mapproxy
- python38Packages.fiona
- python38Packages.labelbox
- python38Packages.rasterio
- python38Packages.tensorboardx
- python39Packages.fiona
- python39Packages.rasterio
- python39Packages.tensorboardx
- tts

  107 packages built successfully:

- aws-adfs <https://gist.github.com/85182a28e179a298a907f4874c50e583> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/8a79dd382a7c8efcb463d912fa205c7c>
- aws-mfa <https://gist.github.com/ec93b399cb75beb9d83e72e9066d4acc>
- aws-sam-cli <https://gist.github.com/2e45bdca0848d78ad326ed2c4a2f1b04>
- awscli <https://gist.github.com/989ee2f0bda4c9d7cfe38acee50fd047>
- awslogs <https://gist.github.com/867090f18064a4b10905e716e83183ec>
- barman <https://gist.github.com/05f0a61755ae1850fa8047a7d92faa52>
- checkov <https://gist.github.com/a274c5694f8a777c8f25f46a87a281c8>
- cloud-custodian <https://gist.github.com/68c829e03a501cd149c9545c53d3133a>
- credstash <https://gist.github.com/c640814954b2f86777b6046d5b59d04e> (python38Packages.credstash)
- deja-dup <https://gist.github.com/26b7471122af54769c81aa39492e3f05>
- duplicity <https://gist.github.com/e133e33446f172aee4ad3cec0fe97aa0>
- duply <https://gist.github.com/3ed3e38e14c08db2e5f104479e4afe51>
- dvc-with-remotes <https://gist.github.com/5cf87fdaa580a18d4afc9379586c62bc>
- elasticsearch-curator <https://gist.github.com/378d922fbd3865cb442c8854c9caae50>
- git-remote-codecommit <https://gist.github.com/6ed0c5167684aac1d9df7441523882fa>
- home-assistant
- iceshelf <https://gist.github.com/95434f4c3d105b29ce8ddd074d05a324>
- lexicon <https://gist.github.com/c74849be9daefb7d46120b3169145ef4>
- luigi <https://gist.github.com/ccccc5a96973d9187a8ed1940ad38d86>
- nixops <https://gist.github.com/021e44b109ffac8d1447cfe3f3bc8c3d>
- python38Packages.aiobotocore <https://gist.github.com/1940a2b2ccbe0e3d7a0eece926ea451a>
- python38Packages.aws-sam-translator <https://gist.github.com/5557929ca4413f6d3a951e38141f96ed>
- python38Packages.aws-xray-sdk <https://gist.github.com/a08ad084202a08183900af800311fd57>
- python38Packages.boto3 <https://gist.github.com/67815beb4ea4742b218209cd4f34953b>
- python38Packages.botocore <https://gist.github.com/3ef90436d117d22d64a0c8f5b7f6740a>
- python38Packages.celery <https://gist.github.com/174907779ae93db585a46fb1b3593bc7>
- python38Packages.certbot-dns-route53 <https://gist.github.com/c2b9fee03014570f39c8cfc17a1d8d13>
- python38Packages.cfn-lint <https://gist.github.com/1d436e44de77358c524db8cf1bf5a5a9>
- python38Packages.chalice <https://gist.github.com/b38bc3d5e8f638fc3373cda763ec2c67>
- python38Packages.django-anymail <https://gist.github.com/802a141ae062ea18a1f8fc0e9c84fbf5>
- python38Packages.django-raster <https://gist.github.com/da69a876ecbbf226493327f2bb3a593a>
- python38Packages.djmail <https://gist.github.com/e5a8e2f669a5b24b86d139321e6207ca>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/342940c61cb0b96f2d11bb9ae1157631>
- python38Packages.flowlogs_reader <https://gist.github.com/dfe796876cd6074da8814b65eb6a779e>
- python38Packages.fs-s3fs <https://gist.github.com/4aae4778c42fa16786b9e1fee24e2f68>
- python38Packages.gensim <https://gist.github.com/6ffc2f3cc9c91198ebb03581136e754c>
- python38Packages.gradient <https://gist.github.com/3bc15b16696abda450c51410de3dc79e>
- python38Packages.hass-nabucasa <https://gist.github.com/8eb21fba7656d73518c8c4f424a0fd21>
- python38Packages.kombu <https://gist.github.com/27fa566d18f9ede2da1dc51424449c4a>
- python38Packages.mapbox <https://gist.github.com/5f4464d24e9b85ece35e6139b0fc2eb9>
- python38Packages.moto <https://gist.github.com/a897c552f57da6a3c0d3353903dc5662>
- python38Packages.pycognito <https://gist.github.com/1201910fbc3b9d38a2e8c11f33b8d011>
- python38Packages.pynamodb <https://gist.github.com/5a6d4ca0efc0a7e313fb54821fa25a58>
- python38Packages.s3fs <https://gist.github.com/14afcbff4f5b93e1e20ef068842a9e40>
- python38Packages.s3transfer <https://gist.github.com/3f9818ce584cf786ab93d64197d1a3f7>
- python38Packages.sagemaker <https://gist.github.com/47e8fc2b86f10fd4406df73a881ed0b7>
- python38Packages.sapi-python-client <https://gist.github.com/e7cb763141393ba8a3d4a1e6eb76da23>
- python38Packages.scrapy <https://gist.github.com/1f6722b9e5cc4219f1d4c9247e9f5c9f>
- python38Packages.scrapy-deltafetch <https://gist.github.com/9553497b1d832cbe23332422a8339bb5>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/839ea774a2e58a8ffbd027efc6114851>
- python38Packages.scrapy-splash <https://gist.github.com/c34bfe21a74d7c2adf7a3bac21f3bbaf>
- python38Packages.serverlessrepo <https://gist.github.com/70f7ffd6f65f3a4b5692c534f215ea3f>
- python38Packages.slack-sdk <https://gist.github.com/8e7ce17b4561c9876dd69c44efd37d5b>
- python38Packages.slicedimage <https://gist.github.com/dc73b0c033862cc35acba86f38e100a7>
- python38Packages.smart_open <https://gist.github.com/82b29d9e3e6bd9c72eb4ea1ce8bdada5>
- python38Packages.snowflake-connector-python <https://gist.github.com/29e35f120d412f88e0263006b33cc11a>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/3ef9b91134aecad67461939af1924fb5>
- python38Packages.warrant <https://gist.github.com/b3d4e6ba04138ede9bc861507008847c>
- python39Packages.aiobotocore <https://gist.github.com/d9cc6ea72c5f2aed13f07f053a04ba9c>
- python39Packages.aws-adfs <https://gist.github.com/82263dc01753c2061900d299c00e1e6b>
- python39Packages.aws-sam-translator <https://gist.github.com/93ef3ca20a448a70cace3ba661353dde>
- python39Packages.aws-xray-sdk <https://gist.github.com/2e4ccbef141d6845cb0be8f98bb1677d>
- python39Packages.boto3 <https://gist.github.com/2f60cd7a4071664de9f8598d566ac23b>
- python39Packages.botocore <https://gist.github.com/df1c07339a544e2c4e7e8efccc8c0417>
- python39Packages.celery <https://gist.github.com/5484eeb8bede327e6ed7756f440b4942>
- python39Packages.certbot-dns-route53 <https://gist.github.com/a80758744cedd965084d3957a0fb8577>
- python39Packages.cfn-lint <https://gist.github.com/e1174030d0d2170e5d5bc49717f1392a>
- python39Packages.chalice <https://gist.github.com/2741f398042cee6149aa678acafcbbce>
- python39Packages.credstash <https://gist.github.com/8c4275e2f6aba1883a7b3aad55ee088a>
- python39Packages.django-anymail <https://gist.github.com/292472ffb7311fd79ea8931f530731dc>
- python39Packages.django-raster <https://gist.github.com/77d13364f4f5b769866c5846dd9abd28>
- python39Packages.djmail <https://gist.github.com/3d5473c4c0e39c18de31edc9bc3d536b>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/e810e0e84ede0ced2df5133d75ba4fb9>
- python39Packages.flowlogs_reader <https://gist.github.com/dce186823bea8d6c0bf355719daf8a9b>
- python39Packages.fs-s3fs <https://gist.github.com/326741ca0cefc19e984aa3af47eab9eb>
- python39Packages.hass-nabucasa <https://gist.github.com/c9d5e24799f18ffc0fe31a77bb453659>
- python39Packages.kombu <https://gist.github.com/0a2a1817e6df2a8f79bc485179e67a41>
- python39Packages.mapbox <https://gist.github.com/3c711beb898a8459ca0be0977a2ec50e>
- python39Packages.moto <https://gist.github.com/eff0e76d651922f1021757178dff3a8f>
- python39Packages.pycognito <https://gist.github.com/b56b1ed4dbf3d2fe0007655564d2344e>
- python39Packages.pynamodb <https://gist.github.com/59ff88a9dda391669f80511164968b40>
- python39Packages.s3fs <https://gist.github.com/2a784fe1ed2057095e61933e2277174f>
- python39Packages.s3transfer <https://gist.github.com/6f765985fc1f55e0fd69e441f2e87641>
- python39Packages.sagemaker <https://gist.github.com/53481578b2eb481650051574c7aba311>
- python39Packages.sapi-python-client <https://gist.github.com/ba57a411569c28acbb8d9099f974e6d3>
- python39Packages.scrapy <https://gist.github.com/8b83c61154fbe668282424790579ef97>
- python39Packages.scrapy-deltafetch <https://gist.github.com/e53864b0014371b1fd934f050004a432>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/881a9cd148f0e2d503e5811aa3d5fcb4>
- python39Packages.scrapy-splash <https://gist.github.com/49406c013a850cb8ca2aabea09ab401a>
- python39Packages.serverlessrepo <https://gist.github.com/501feddcc10c3034643b2af390a7c1e6>
- python39Packages.slack-sdk <https://gist.github.com/c8697f606fbaf3a871a978baae1b91b4>
- python39Packages.slicedimage <https://gist.github.com/4d764eac5663f17b847b79702a8bfe48>
- python39Packages.warrant <https://gist.github.com/8d41231306e59cac2de25518d0f2d53f>
- s3bro <https://gist.github.com/0c8b47fad997bd921748626bde138dd5>
- s4cmd <https://gist.github.com/cc09beffb28ae59594e9a8bdafc01ada>
- sourcehut.buildsrht <https://gist.github.com/175423cc34e78fa589e18a53e8394a7f>
- sourcehut.dispatchsrht <https://gist.github.com/18f5425302279f1caafbe6c9bd129d54>
- sourcehut.gitsrht <https://gist.github.com/4dbaa6a0944e79d512e73102ff5887b7>
- sourcehut.hgsrht <https://gist.github.com/3e4b6a66baaae4072ddff5c682e2ce37>
- sourcehut.hubsrht <https://gist.github.com/4ee90f5d33a9cfd15091eaaf3ff7a1c6>
- sourcehut.listssrht <https://gist.github.com/edd86ee0155e9a86a5f2486e63e04ab6>
- sourcehut.mansrht <https://gist.github.com/71436e7f6fb5ce1a9796ca874312ef50>
- sourcehut.metasrht <https://gist.github.com/3f4d6f2f8f148d22c18c1f58520dfb89>
- sourcehut.pastesrht <https://gist.github.com/d9a0f0009ae507142076b49b65f3180d>
- sourcehut.todosrht <https://gist.github.com/dd0c254dcd3012cccc758eacf9cd98c0>
- streamlit <https://gist.github.com/6d80fbf0249db2794bdbae1bafe84a85>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
