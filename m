From: "Santhosh Kannan" <santhoshknn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: 2022.3 -> 2023.1
Date: Fri, 31 Mar 2023 05:17:47 +0000
Message-ID: <224024.patch.f562b94c8e7c@nixpkgs.nixlore.dev>
In-Reply-To: <224024@nixpkgs.nixlore.dev>
References: <224024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224024/commits/f562b94c8e7c0178fb33b3864c0faec42e2a4483
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 234 +++++++++---------
 1 file changed, 117 insertions(+), 117 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index de8f51bc2cec..c36287014171 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -3,50 +3,50 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "1b46ff0791bcb38ecb39c5f4a99941f99ed73d4f6d924a2042fdb55afc5fc03d",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.3.tar.gz",
-      "build_number": "223.8836.42"
+      "version": "2023.1",
+      "sha256": "4b7f431dec981601f4c4e217612f582ffd6c8aa53d03604f518eb1f35357ec6a",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.tar.gz",
+      "build_number": "231.8109.174"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "a5575ff7e80dd4e9390eb64fc54ed4a924403950da0c38da548de3c4bd97b34b",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.3.3.tar.gz",
-      "build_number": "223.8617.3"
+      "version": "2023.1",
+      "sha256": "0512cef755d7a465a8a525fc88b443a5f8ace062f5aa0598e51e38d2ad34f341",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1.tar.gz",
+      "build_number": "231.8109.163"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2022.3.2",
+      "version": "2023.1",
       "sha256": "987f6dca9518da262f556ba1a5afe6190cc5c13a6692c194b4f9ee05d4e66318",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-223.8617.56.tar.gz",
-      "build_number": "223.8617.56"
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-231.8109.187.tar.gz",
+      "build_number": "231.8109.187"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "8c85b56b4e226739a0e36549f5f80fed4cbf2b2798eff442499f5779396a6917",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.3.tar.gz",
-      "build_number": "223.8836.34"
+      "version": "2022.3.4",
+      "sha256": "f8ff96336c416ab56abea03819cb3637a1d46b80a88e8544f1e9e98746b781ac",
+      "url": "https://download.jetbrains.com/go/goland-2022.3.4.tar.gz",
+      "build_number": "223.8836.56"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "699492fb5a9de750250fdaadca5fc9212114ee445a50875b59bbc99f0187c2e4",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.3.tar.gz",
-      "build_number": "223.8836.41"
+      "version": "2023.1",
+      "sha256": "e6fe45c9df8e763ee3278444b5fb1003910c436752e83221e0303a62c5e81eaa",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.tar.gz",
+      "build_number": "231.8109.175"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "c302bd84b48a56ef1b0f033e8e93a0da5590f80482eae172db6130da035314a6",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.3.tar.gz",
-      "build_number": "223.8836.41"
+      "version": "2023.1",
+      "sha256": "3029c751c36d86fef0021feceb8f3010d37aebd42aef6d6aed9e3b9207c2d2ac",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.tar.gz",
+      "build_number": "231.8109.175"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -68,18 +68,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "fe84e586ce8da916abf481e02959742a20bab6ba3cdf447370ac8b2d5115211c",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3.tar.gz",
-      "build_number": "223.8836.43"
+      "version": "2023.1",
+      "sha256": "e8e9ed964ef8a397ad920ccaad41b30c3f29a2e125e7a5c4be50db791099e068",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1.tar.gz",
+      "build_number": "231.8109.197"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "50c37aafd9fbe3a78d97cccf4f7abd80266c548d1c7ea4751b08c52810f16f2d",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3.tar.gz",
-      "build_number": "223.8836.43"
+      "version": "2023.1",
+      "sha256": "26c3f49ad899178105943eb63e1abae85c40f2f44362a2b20629a6263a4f8da6",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1.tar.gz",
+      "build_number": "231.8109.197"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -92,68 +92,68 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "18dec5191b07a455d3c3dcb0bcc146fbe83ebb411addaf89e895d373728d932e",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.3.tar.gz",
-      "build_number": "223.8836.42"
+      "version": "2023.1",
+      "sha256": "f9eabc980d82a9c9b27bc84daa7f1e786f41b17bbbfeca282985c6ed87e768ec",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.tar.gz",
+      "build_number": "231.8109.174"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2022.3.4",
-      "sha256": "c33f72b5e26f347983b7bae92608d9b4343dcbb400736addb0793407aedc3260",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.4.tar.gz",
-      "build_number": "223.8836.50"
+      "version": "2023.1",
+      "sha256": "bd074c7bafdcfcce4db001a4356040d0badd7cd2f65418a35b4156b00a07e94b",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.tar.gz",
+      "build_number": "231.8109.174"
     }
   },
   "x86_64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "d07ecaf7e3950cbbc445b59049a40b018a07e0f7031169b28acb185d74b1b20c",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.3.dmg",
-      "build_number": "223.8836.42"
+      "version": "2023.1",
+      "sha256": "f3e30a41c183d3ed929324dc2531c07374e59fa12185ced97b9b6800896e4f1e",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.dmg",
+      "build_number": "231.8109.174"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "e9da8036c7d268368b3f82034389481730cb663b809659b1fa1ab91fd9bdc8cd",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.3.3.dmg",
-      "build_number": "223.8617.3"
+      "version": "2023.1",
+      "sha256": "5de7f381f20c52bd0c96977f9d000033f0decd3912eaf0776eff540ec06c0881",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1.dmg",
+      "build_number": "231.8109.163"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2022.3.2",
+      "version": "2023.1",
       "sha256": "26ff68ea27952c1adc651ad5f2fae7ad4ca7b744f70f582bdf1bd4c1d17132f4",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-223.8617.56.dmg",
-      "build_number": "223.8617.56"
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-231.8109.187.dmg",
+      "build_number": "231.8109.187"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "70d98ed21d52f7cabd4a1f8a1153388e8675220118eed9c767a82172b2dc2453",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.3.dmg",
-      "build_number": "223.8836.34"
+      "version": "2022.3.4",
+      "sha256": "c42568393732fd8c25f81167a9e984c79c84095a9d394138c014814738ad5628",
+      "url": "https://download.jetbrains.com/go/goland-2022.3.4.dmg",
+      "build_number": "223.8836.56"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "7837002f5998d683ab547e2548e1ac863b359d20a935c11ff0a27d858e64a522",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.3.dmg",
-      "build_number": "223.8836.41"
+      "version": "2023.1",
+      "sha256": "233cc0253921bb002bd20eff0e493864b5b7ad951cd806d29a702cf1a6934f0f",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.dmg",
+      "build_number": "231.8109.175"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "500b38341a13f2365b0052fadc91f83431db27c223036458171298a3bdd4b8b9",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.3.dmg",
-      "build_number": "223.8836.41"
+      "version": "2023.1",
+      "sha256": "1e8498336a5c4d90518f47d687a167adbe0e634d1f7d10530164c84542b91677",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.dmg",
+      "build_number": "231.8109.175"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -175,18 +175,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "2681947868b6f64a9b528fb2083347cd15f1094f1e880a25eaa1c96eb7a1406f",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3.dmg",
-      "build_number": "223.8836.43"
+      "version": "2023.1",
+      "sha256": "01ef3582e4b0617649e4c0784a9a5be952688796766c34e025bc0cad5ba18a0f",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1.dmg",
+      "build_number": "231.8109.197"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "290ab690c193563e0b2afc88e9d01feca319e2bc366a3677c8870ac8ba8d7e6f",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3.dmg",
-      "build_number": "223.8836.43"
+      "version": "2023.1",
+      "sha256": "1b4b171d48ba046679de94985f20f3574af53e6d5fad9aab7bed0d820e504c4a",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1.dmg",
+      "build_number": "231.8109.197"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -199,68 +199,68 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "f6583f4c9b9cb3fb1079968565c3f65f6a05329724e1dbb5c29ac348fc86cd9d",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.3.dmg",
-      "build_number": "223.8836.42"
+      "version": "2023.1",
+      "sha256": "fba60e34520c807ba0a9124802e5782e2b4c8e63c27e07968b9cb642f0fc0a77",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.dmg",
+      "build_number": "231.8109.174"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2022.3.4",
-      "sha256": "9146df417dcddaab5a58e1b9495c0b3d1e6c81ad9d61d354e54cbd24ba254351",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.4.dmg",
-      "build_number": "223.8836.50"
+      "version": "2023.1",
+      "sha256": "35f110baf5a37232175a367c524a4cb04216bc2c0b0767506449648df6a12032",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.dmg",
+      "build_number": "231.8109.174"
     }
   },
   "aarch64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "c271f9c704626a14381e6fd8f99b2cd5a370545c660e059b8afd677c8558dd7b",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.42"
+      "version": "2023.1",
+      "sha256": "83c9fffa1f8890a36db5fed21a49133989cb59bd98f8011ea0a6fdae7e2a7eb3",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1-aarch64.dmg",
+      "build_number": "231.8109.174"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "ef76c7d61c64f7f0f831ef2774bd908e68d651a20648fc4e63618e24a81be6dd",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.3.3-aarch64.dmg",
-      "build_number": "223.8617.3"
+      "version": "2023.1",
+      "sha256": "17a74498378758bd2963e775dea7b77744a7072778a07a5685375b07acbd537b",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1-aarch64.dmg",
+      "build_number": "231.8109.163"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2022.3.2",
+      "version": "2023.1",
       "sha256": "776ff0a5f0293cd4b4c29380199757b359e6e195a57b69d2cef73f9cc44ee456",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-223.8617.56-aarch64.dmg",
-      "build_number": "223.8617.56"
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-231.8109.187-aarch64.dmg",
+      "build_number": "231.8109.187"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "6414ffacecbdc5f02c5ad30a4ba710c8a9b59753eb27376b0df9856696d7ee5f",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.34"
+      "version": "2022.3.4",
+      "sha256": "279b522a7ee3c22dd0b5eec20b116921209008d4d50d0d5a7a08a13fb98914c9",
+      "url": "https://download.jetbrains.com/go/goland-2022.3.4-aarch64.dmg",
+      "build_number": "223.8836.56"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "f7c98311b8520050f15f8ffb169a8a0f511958f4e4d39eff3891bc62c5d16920",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.41"
+      "version": "2023.1",
+      "sha256": "33964525cb28ac199e39e3c8eac4128874963f3292d5074257ae54fe1df9f986",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1-aarch64.dmg",
+      "build_number": "231.8109.175"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "627fdf0818f829ffa3c63275d51128ca23f27bca9945508e4743716856329043",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.41"
+      "version": "2023.1",
+      "sha256": "6e2ca530fe082f79724fb89849e06fa91b8c17089430f9633a7e9a813204151f",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1-aarch64.dmg",
+      "build_number": "231.8109.175"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -282,18 +282,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "270388941ad525c5a96e885b3450a345e34ec82c2360c82554aa1d3537bc0fd9",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.43"
+      "version": "2023.1",
+      "sha256": "59ed747fa81718bee0714da08ad9041c828fe7ca459ac3a004277eef71b463bd",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1-aarch64.dmg",
+      "build_number": "231.8109.197"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "d53b7ea764cd89cea81ebefe630a151627d4d71657868bd35296fd994524105a",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.43"
+      "version": "2023.1",
+      "sha256": "8caa44cef3c83bf8d059b7582951d411a854083aa34b3c3e72bc47daa3bd65a8",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1-aarch64.dmg",
+      "build_number": "231.8109.197"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -306,18 +306,18 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "317c9bd172cf7484d57781fafe8d317f6e1478141bbe30ac364aaa48a0cdc692",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.42"
+      "version": "2023.1",
+      "sha256": "56d0202ea1261eb8ac5bd24f1cb044282cda5bd6c8306d3ec606109a3fe28fba",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1-aarch64.dmg",
+      "build_number": "231.8109.174"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2022.3.4",
-      "sha256": "66020aa7607eb31c2b1f278f7999078d2bfe74bac0f84f86ad8f51cf4c1e4415",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.4-aarch64.dmg",
-      "build_number": "223.8836.50"
+      "version": "2023.1",
+      "sha256": "91f4a8f63c36407e9431a97a1ecc33762f67afd488046796cf4cca3a6709518c",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1-aarch64.dmg",
+      "build_number": "231.8109.174"
     }
   }
 }
