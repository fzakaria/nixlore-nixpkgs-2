From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Python_dvc_=E2=80=98platformdirs=E2=80=99_has_no_attribute_?= =?utf-8?q?=E2=80=98site=5Fcache=5Fdir=E2=80=99?=
Date: Wed, 31 May 2023 16:14:57 +0000
Message-ID: <232790.c1570530435@nixpkgs.nixlore.dev>
In-Reply-To: <232790@nixpkgs.nixlore.dev>
References: <232790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232790#issuecomment-1570530435
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like platformdirs is getting upgraded in nixpkgs https://github.com/NixOS/nixpkgs/pull/232987 this should resolve the current issue. Although until that's merged dvc is still broken.
