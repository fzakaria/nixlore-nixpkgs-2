From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] runc: 1.1.4 -> 1.1.5
Date: Tue, 11 Apr 2023 18:18:23 +0000
Message-ID: <225483.r1379842614@nixpkgs.nixlore.dev>
In-Reply-To: <225483@nixpkgs.nixlore.dev>
References: <225483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225483#pullrequestreview-1379842614
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changelog](https://github.com/opencontainers/runc/releases/tag/v1.1.5) looks good and functional tests show no issue.

Result of `nixpkgs-review pr 225483` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages built:

- buildah
- buildah.man
- cri-o
- cri-o.man
- flintlock
- hci
- hercules-ci-agent
- hercules-ci-agent.data
- ignite
- img
- k3s
- krunvm
- nvidia-podman
- podman
- podman.man
- runc
- runc.man

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
