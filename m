From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.gbulb,_pythonPackages.pygtkspell?= =?utf-8?q?check:_fix_SkyTemple=E2=80=99s_dependencies?=
Date: Sat, 27 Aug 2022 22:31:26 +0000
Message-ID: <188479.c1229280691@nixpkgs.nixlore.dev>
In-Reply-To: <188479@nixpkgs.nixlore.dev>
References: <188479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188479#issuecomment-1229280691
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably should be in `propagatedNativeBuildInputs` I'm not sure if it should be propagated, but I guess that kinda makes sense, I will leave that decision to people who are more familiar with Nixpkgs Python ecosystem.
