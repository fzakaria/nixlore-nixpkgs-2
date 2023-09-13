From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/environment:_drop_QT=5FPLUGIN=5FPATH_for_?= =?utf-8?q?qt4_and_kde4_as_they_has_b=E2=80=A6?=
Date: Wed, 13 Sep 2023 06:45:39 +0000
Message-ID: <254833.c1717040862@nixpkgs.nixlore.dev>
In-Reply-To: <254833@nixpkgs.nixlore.dev>
References: <254833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254833#issuecomment-1717040862
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`KDEDIRS` appears to be a leftover from KDE4, so that should probably be removed as well.
