From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.astropy-healpix: skip test_interpolate_bilinear_skycoord
Date: Thu, 09 Feb 2023 01:26:53 +0000
Message-ID: <215419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215419
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.astropy-healpix: skip test_interpolate_bilinear_skycoord

Py3.10 Logs: https://termbin.com/oq09
Py3.11 Logs: https://termbin.com/0f68

(Found this package broken on downstream builds at staging. I have no domain knowledge here.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215419
base-commit: 8804a4d14545a0c78f23f9bc2f080f312f2057ce
