From: "ThreshMain" <martinkos007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: update.py version update
Date: Wed, 30 Mar 2022 01:37:01 +0000
Message-ID: <166347.patch.553b2f048a98@nixpkgs.nixlore.dev>
In-Reply-To: <166347@nixpkgs.nixlore.dev>
References: <166347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166347/commits/553b2f048a98c8432d04dfa38bb3e295d1b1c504
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 162 +++++++++---------
 1 file changed, 81 insertions(+), 81 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 83f486edfcf9..df97f2abfe7e 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -3,9 +3,9 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2021.3.3",
-      "sha256": "35986be8adfe0a291a0d2d550c1bf4861ae6c33ecbc71198a472e0ac01a0f10d",
-      "url": "https://download.jetbrains.com/cpp/CLion-2021.3.3.tar.gz",
+      "version": "2021.3.4",
+      "sha256": "f3b0b9e0dd0cd4aebef5d424e7a22868c732daad47d6c94f73630cef449ccf78",
+      "url": "https://download.jetbrains.com/cpp/CLion-2021.3.4.tar.gz",
       "version-major-minor": "2021.3"
     },
     "datagrip": {
@@ -19,25 +19,25 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2021.3.3",
-      "sha256": "9d2b709703516eddeb7f4d6568a7de2e268de4258c7bc7787baee806fbaee4a3",
-      "url": "https://download.jetbrains.com/go/goland-2021.3.3.tar.gz",
+      "version": "2021.3.4",
+      "sha256": "e7cb7845bdd71a3caf7cf27c4e44219ac805f13a6b154351b7d285ae34ab407e",
+      "url": "https://download.jetbrains.com/go/goland-2021.3.4.tar.gz",
       "version-major-minor": "2021.3"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2021.3.2",
-      "sha256": "99e2225846d118e3190023abc65c8b2c62a1d1463f601c79a20b9494c54a08c9",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2021.3.2.tar.gz",
+      "version": "2021.3.3",
+      "sha256": "38ba4721d459efc55b83bbffdcd3888b2eb9d98ef3226967fb05ffc5fbcc96e5",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2021.3.3.tar.gz",
       "version-major-minor": "2021.3"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-no-jbr.tar.gz",
-      "version": "2021.3.2",
-      "sha256": "face5d154a2c9244b278bfc6dca37218ae3344090526a0679086eff9b0c56670",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2021.3.2-no-jbr.tar.gz",
+      "version": "2021.3.3",
+      "sha256": "2a3295fca08060ad515f6c7198879d09963724cfb36af3ea94f16dcd76636470",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2021.3.3-no-jbr.tar.gz",
       "version-major-minor": "2021.3"
     },
     "mps": {
@@ -51,25 +51,25 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2021.3.2",
-      "sha256": "761b347142035e8b74cc5a9939100af9d45f1f6ee29de1e78cd6b1ff06fe20e2",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2021.3.2.tar.gz",
+      "version": "2021.3.3",
+      "sha256": "df22f80b920f18d04ab9da18886b9102ec4cbe1d2a7f659a715f233eb4a37193",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2021.3.3.tar.gz",
       "version-major-minor": "2021.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2021.3.2",
-      "sha256": "f1ae01f471d01c6f09aab0a761c6dea9834ef584f2aaf6d6ebecdce6b55a66e8",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2021.3.2.tar.gz",
+      "version": "2021.3.3",
+      "sha256": "06ef4152d59b97da1186cdf288588d20d69a689fe75b2140130fa5d8326d07ad",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2021.3.3.tar.gz",
       "version-major-minor": "2021.3"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2021.3.2",
-      "sha256": "6bd9573a84c1f2ae6b9b6612f0859aee21133f479ace43602dc0af879f9d9e67",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2021.3.2.tar.gz",
+      "version": "2021.3.3",
+      "sha256": "0135af18088581891717bf5d6156902a166adb853fd0415ad52c6414f3a8cfc7",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2021.3.3.tar.gz",
       "version-major-minor": "2021.3"
     },
     "rider": {
@@ -83,17 +83,17 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2021.3.2",
-      "sha256": "697510ee2401bb7cbe75193f015d8c2dd1677117defbc2a6f5f3c1443f20dea2",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2021.3.2.tar.gz",
+      "version": "2021.3.3",
+      "sha256": "601f51c8e8db6a3e7686ce0005a284682ff6893a9a4d9360d36b6848887f8e40",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2021.3.3.tar.gz",
       "version-major-minor": "2021.3"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2021.3.2",
-      "sha256": "18a53c1b1b92e9b7e516b425a390f23f46b880a704d1cb223d1ba64410b15060",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2021.3.2.tar.gz",
+      "version": "2021.3.3",
+      "sha256": "22425a654298da7366c38627e8789e25474533f39cbb58fba0a5a10139a0b5d3",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2021.3.3.tar.gz",
       "version-major-minor": "2021.3"
     }
   },
@@ -101,9 +101,9 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2021.3.3",
-      "sha256": "342a4d8549ae4623a5edfa7f9737887cf0a25c1a61bb414b54b742b1c5a1a84d",
-      "url": "https://download.jetbrains.com/cpp/CLion-2021.3.3.dmg",
+      "version": "2021.3.4",
+      "sha256": "07bee2ba37ef1d67f9fa4232740aa5d91d34b4348e99607993d6afebb19cf58a",
+      "url": "https://download.jetbrains.com/cpp/CLion-2021.3.4.dmg",
       "version-major-minor": "2021.3"
     },
     "datagrip": {
@@ -117,25 +117,25 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2021.3.3",
-      "sha256": "4b245b6fe0cf588adbf36e68f12397d5fd311b0b6d49f17ba374ebaa10d207c9",
-      "url": "https://download.jetbrains.com/go/goland-2021.3.3.dmg",
+      "version": "2021.3.4",
+      "sha256": "623a6b11860861438e0fdc35b61fc14a4fe714fc4bef1affd599b286e676b34f",
+      "url": "https://download.jetbrains.com/go/goland-2021.3.4.dmg",
       "version-major-minor": "2021.3"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2021.3.2",
-      "sha256": "20d8cee2bbedaeb0ea388f795e13d08eca5b59e59d4e980ac2d8bc07c9fed3e9",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2021.3.2.dmg",
+      "version": "2021.3.3",
+      "sha256": "c813eda533b09ae5c88960d431b1734ddf2089b4be8ddb632865f6eae792776d",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2021.3.3.dmg",
       "version-major-minor": "2021.3"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2021.3.2",
-      "sha256": "9f574562b866e6ccc3d2f9b4c245c45844d1d0fd54be3dbdcc893d40ba1cf54a",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2021.3.2.dmg",
+      "version": "2021.3.3",
+      "sha256": "8d464b27584af2b3801d1670a972a2f41c4407f69cbaa49c36fd1116525cb40a",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2021.3.3.dmg",
       "version-major-minor": "2021.3"
     },
     "mps": {
@@ -149,25 +149,25 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2021.3.2",
-      "sha256": "596a9d5fdc30d5fba65ddd482da90f9d555fed748b930587562022bfe7df4e14",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2021.3.2.dmg",
+      "version": "2021.3.3",
+      "sha256": "5a9c72a9af0ab725ef95d4bb9f760d4766ea56c1af0d48f798befd5a26094cc5",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2021.3.3.dmg",
       "version-major-minor": "2021.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2021.3.2",
-      "sha256": "b8f41f5dddeda0ed5f5c81ba57d2560ccc6e227987882fb6bf305b5d1d8c6909",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2021.3.2.dmg",
+      "version": "2021.3.3",
+      "sha256": "5b4d5a5742481914741d6e472e344d79c1d806d6b11c02454e05a597c750e983",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2021.3.3.dmg",
       "version-major-minor": "2021.3"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2021.3.2",
-      "sha256": "188b998660e7cfb7ac1364c818c008a5608ab2aeb17c6cc19d1d9dda547d3775",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2021.3.2.dmg",
+      "version": "2021.3.3",
+      "sha256": "cc29e5553e3aded9af42c78b22d229a6c0099326b29a051e1d2a9a8a6b163853",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2021.3.3.dmg",
       "version-major-minor": "2021.3"
     },
     "rider": {
@@ -181,17 +181,17 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2021.3.2",
-      "sha256": "ba27c14b21d66ca96a64ceb7dc5d9f0952254a5f405b3201f51d2ad3cc749a96",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2021.3.2.dmg",
+      "version": "2021.3.3",
+      "sha256": "3d9a6fb042f4cb02a83947376c433819dfed1405904216c91aaa388a131b5692",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2021.3.3.dmg",
       "version-major-minor": "2021.3"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2021.3.2",
-      "sha256": "932d4920f831d1ceae68a474444c37d986277d8d3288d3aab93dd43d99336a36",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2021.3.2.dmg",
+      "version": "2021.3.3",
+      "sha256": "6022149e54723f4cf90b34d0bd264c9b4c733ce045bf4616110fbda4f2f30b59",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2021.3.3.dmg",
       "version-major-minor": "2021.3"
     }
   },
@@ -199,9 +199,9 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2021.3.3",
-      "sha256": "fbf651fa4a5925fe729be30ca8a6fa3be84dc4d7827dbcf74f4d28c52b903cc2",
-      "url": "https://download.jetbrains.com/cpp/CLion-2021.3.3-aarch64.dmg",
+      "version": "2021.3.4",
+      "sha256": "4c72ca10b41c059a81c925dc4f55e5e2034f9d850856d24e796763744883fed1",
+      "url": "https://download.jetbrains.com/cpp/CLion-2021.3.4-aarch64.dmg",
       "version-major-minor": "2021.3"
     },
     "datagrip": {
@@ -215,25 +215,25 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2021.3.3",
-      "sha256": "54397d48e20fb534206e13f84b35868b1eaea13175176487b1239b23db4e13db",
-      "url": "https://download.jetbrains.com/go/goland-2021.3.3-aarch64.dmg",
+      "version": "2021.3.4",
+      "sha256": "257582ff7dcf039360c96fa0ed7ab854c6940ce555a38356fec87f08e307fdfb",
+      "url": "https://download.jetbrains.com/go/goland-2021.3.4-aarch64.dmg",
       "version-major-minor": "2021.3"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2021.3.2",
-      "sha256": "79e540fb0cd480837b3a954e4802f4f252073955393e8927c9c1b28c37112d51",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2021.3.2-aarch64.dmg",
+      "version": "2021.3.3",
+      "sha256": "bc50fea44e5728f3091315a58eb31d9dc7e0d80b95351ef244d7eeed2bfaadc0",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2021.3.3-aarch64.dmg",
       "version-major-minor": "2021.3"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2021.3.2",
-      "sha256": "511c6aed9c5cd4c7665a9bac9ba94582977013244cbe88b820eb5464fce91a1c",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2021.3.2-aarch64.dmg",
+      "version": "2021.3.3",
+      "sha256": "3f08c6f2be7943242922dd6af41ccffd0af6f457d37fd48bfd7d69a29b9f1a96",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2021.3.3-aarch64.dmg",
       "version-major-minor": "2021.3"
     },
     "mps": {
@@ -247,25 +247,25 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2021.3.2",
-      "sha256": "ba15c3f843c85141a9adaec1c4611224a853bd98649148751e34ac304591a314",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2021.3.2-aarch64.dmg",
+      "version": "2021.3.3",
+      "sha256": "382cdc90497b461719b99e4df1ac2b88b301fa165cd66decc5696aaab65f9909",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2021.3.3-aarch64.dmg",
       "version-major-minor": "2021.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2021.3.2",
-      "sha256": "407bf395cfb6d61f1c0861c7679b197238780e82a019e10162b8cd7130edb15a",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2021.3.2-aarch64.dmg",
+      "version": "2021.3.3",
+      "sha256": "90c671a75d4a4461f5f96dafe0d40d85fda9f28fb8af92f3224ad8eb81ebbb30",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2021.3.3-aarch64.dmg",
       "version-major-minor": "2021.3"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2021.3.2",
-      "sha256": "12fa34d1e60a555bac230acea9cd46c7adfe9ca42ff3e458c79d33e5b88eb8db",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2021.3.2-aarch64.dmg",
+      "version": "2021.3.3",
+      "sha256": "a3d6220312258586d6ee6dc5ddd3f47936fa34bb1abf88bc6d43a16c0c0de7c1",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2021.3.3-aarch64.dmg",
       "version-major-minor": "2021.3"
     },
     "rider": {
@@ -279,17 +279,17 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2021.3.2",
-      "sha256": "33773222b2fa14300de5ed12ca96c3442b933f66cef67cebc9610e5cef51c75e",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2021.3.2-aarch64.dmg",
+      "version": "2021.3.3",
+      "sha256": "d84d57766f6280070cb5c494751576a8843fab71fe4605d18653e1513fdff230",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2021.3.3-aarch64.dmg",
       "version-major-minor": "2021.3"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2021.3.2",
-      "sha256": "f4788ec0c55123b1f4e14934792f65bf8040e2a2ee673e985b50b8feded60408",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2021.3.2-aarch64.dmg",
+      "version": "2021.3.3",
+      "sha256": "bac440c5a07c9059836dd2bc68aa3331f9c82dc9fb19124cda52cd5ba2f071e7",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2021.3.3-aarch64.dmg",
       "version-major-minor": "2021.3"
     }
   }
