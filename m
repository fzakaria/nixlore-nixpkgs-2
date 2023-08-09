From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_qgnomeplatform:_0.8.4_=E2=86=92_0.9.1?=
Date: Wed, 09 Aug 2023 00:30:39 +0000
Message-ID: <245166.c1670484534@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166#issuecomment-1670484534
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that just Qt6 apps or all Qt apps? I saw at least [FedoraQt/QGnomePlatform@5fe754e](https://github.com/FedoraQt/QGnomePlatform/commit/5fe754e510a6700c766302b15931a421d2658f46) and [FedoraQt/QGnomePlatform@d0d8f41](https://github.com/FedoraQt/QGnomePlatform/commit/d0d8f412de8f3e06e146b6c36f78a6311bd9a0ec). I personally am okay to fetchpatch these two first since I am not sure if I want to land this PR

After doing some quick testing, it looks like it's just Qt6 apps. So it's possible it might have started happening a few months ago because the apps I used might have updated from Qt5 to Qt6 around that time
