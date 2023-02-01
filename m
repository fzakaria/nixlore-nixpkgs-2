From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-rerunfailures:_10.3_?= =?utf-8?q?=E2=86=92_11.0?=
Date: Wed, 01 Feb 2023 00:20:08 +0000
Message-ID: <213866.c1411257613@nixpkgs.nixlore.dev>
In-Reply-To: <213866@nixpkgs.nixlore.dev>
References: <213866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213866#issuecomment-1411257613
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first guess would be due to `python3.pkgs.build` and `home-assistant`.

We're past the breaking changes listed, so going through staging should be fine. Setting to draft until rebased and retargeted.
