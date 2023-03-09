From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd-oomd:_avoid_unintentionally_creat?= =?utf-8?q?ing_the_systemd-oomd_u=E2=80=A6?=
Date: Thu, 09 Mar 2023 09:15:40 +0000
Message-ID: <220232.c1461627749@nixpkgs.nixlore.dev>
In-Reply-To: <220232@nixpkgs.nixlore.dev>
References: <220232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220232#issuecomment-1461627749
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Drive-by: Is it time that we stop supporting hybrid cgroup hierarchy by the way ? I think every major distro has dropped support

This PR looks good, let's merge it. Can you open another issue about dropping hybrid cgroups? It might be more controversial and it makes no sense to delay this PR on the discussion.
