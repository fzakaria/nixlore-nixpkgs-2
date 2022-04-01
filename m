From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F48:_0.48.23_=E2=86=92_0.48.24?=
Date: Fri, 01 Apr 2022 01:41:22 +0000
Message-ID: <166550.c1085304362@nixpkgs.nixlore.dev>
In-Reply-To: <166550@nixpkgs.nixlore.dev>
References: <166550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166550#issuecomment-1085304362
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fine to backport, note that we have vala 0.48.19 on 21.11 so bot based backport won't work and there is only one vala_0_48 user on 21.11 (xfce4-dockbarx-plugin).
