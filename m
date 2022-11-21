From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mautrix-facebook:_unstable-2022-05-06_=E2=86=92?= =?utf-8?q?_0.4.1?=
Date: Mon, 21 Nov 2022 13:44:24 +0000
Message-ID: <201357.c1322087963@nixpkgs.nixlore.dev>
In-Reply-To: <201357@nixpkgs.nixlore.dev>
References: <201357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201357#issuecomment-1322087963
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, we just use `python3.meta.platforms`, which `buildPythonPackage` sets by default.
