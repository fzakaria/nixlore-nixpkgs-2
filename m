From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vala:_0.56.7_=E2=86=92_0.56.9?=
Date: Wed, 05 Jul 2023 01:48:44 +0000
Message-ID: <241298.c1620904107@nixpkgs.nixlore.dev>
In-Reply-To: <241298@nixpkgs.nixlore.dev>
References: <241298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241298#issuecomment-1620904107
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build current Vala [main](https://github.com/GNOME/vala/commit/b19a389577698a2778bf3c782b04ef34a3c9a961) with graphviz disabled after resolving a trivial conflict introduced in [the only `libvaladoc/` change in `0.56.9..main`](https://github.com/GNOME/vala/commit/ebc28720597ae902134dc391e0d96aef767ca17a) so for now maintaining this shouldn't be a too painful thing :thinking:
