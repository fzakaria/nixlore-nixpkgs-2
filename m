From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_qgnomeplatform:_0.8.4_=E2=86=92_0.9.1?=
Date: Wed, 09 Aug 2023 00:22:36 +0000
Message-ID: <245166.c1670479103@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166#issuecomment-1670479103
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cursor issues with Qt apps on Wayland

Is that just Qt6 apps or all Qt apps? I saw at least https://github.com/FedoraQt/QGnomePlatform/commit/5fe754e510a6700c766302b15931a421d2658f46 and https://github.com/FedoraQt/QGnomePlatform/commit/d0d8f412de8f3e06e146b6c36f78a6311bd9a0ec. I personally am okay to fetchpatch these two first since I am not sure if I want to land this PR :upside_down_face:
