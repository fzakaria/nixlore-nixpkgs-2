From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.22.13 -> 3.22.14
Date: Mon, 19 Dec 2022 13:25:41 +0000
Message-ID: <206856.c1357668448@nixpkgs.nixlore.dev>
In-Reply-To: <206856@nixpkgs.nixlore.dev>
References: <206856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206856#issuecomment-1357668448
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested tested by:
* `nix-build -A qgis-ltr`
* running built binary with test project from QGIS source code `./result/bin/qgis ../../../osgeo/qgis/code/tests/testdata/quickapp_project.qgs`
![screen-imincik-2022-12-19-14:16:42](https://user-images.githubusercontent.com/476346/208436050-c85fdc80-04b0-4bef-9106-ab898919895b.png)
