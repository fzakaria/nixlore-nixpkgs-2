From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kube3d 1.7.0 -> 3.0.0
Date: Fri, 24 Jul 2020 23:40:16 +0000
Message-ID: <93680.c663774597@nixpkgs.nixlore.dev>
In-Reply-To: <93680@nixpkgs.nixlore.dev>
References: <93680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93680#issuecomment-663774597
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skaffold has an optional dependency on k3d. Yesterday compatibility with k3d v3 was merged and will be the only supported version going forward, so ahortly after skaffold cuts a releas I'll update skaffold as well.
