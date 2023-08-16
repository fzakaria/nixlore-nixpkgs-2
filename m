From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Intel OneVPL-intel-gpu
Date: Wed, 16 Aug 2023 18:58:37 +0000
Message-ID: <249596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249596
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The `OneVPL-intel-gpu` library is needed as a dependency of `intel-media-sdk` to support QSV hardware acceleration on intel alderlake and newer GPUs. Currently `libmfx` in `intel-media-sdk` tries to dispatch to the OneVPL backend and fails.

**Metadata**

* homepage URL: https://www.intel.com/content/www/us/en/developer/tools/oneapi/onevpl.html
* source URL: https://github.com/oneapi-src/oneVPL-intel-gpu
* license: mit
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249596
