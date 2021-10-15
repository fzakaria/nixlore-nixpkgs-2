From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sickgear:_0.24.15_=E2=86=92_0.25.11?=
Date: Fri, 15 Oct 2021 05:19:14 +0000
Message-ID: <141654.c944011211@nixpkgs.nixlore.dev>
In-Reply-To: <141654@nixpkgs.nixlore.dev>
References: <141654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141654#issuecomment-944011211
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  So I need to include all of those packages from nix in the build (I only ask because there are a lot of them sweat_smile

If it is overwheliming you could leave the current version (which still had dependencies in `/lib`) and leave the version bump for a future person to do the refactoring.
