From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_20_10: 20.10.9 -> 20.10.12
Date: Thu, 06 Jan 2022 16:16:19 +0000
Message-ID: <153730.r845792591@nixpkgs.nixlore.dev>
In-Reply-To: <153730@nixpkgs.nixlore.dev>
References: <153730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153730#pullrequestreview-845792591
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/containerd/containerd/releases/tag/v1.4.12
https://docs.docker.com/engine/release-notes/#201011
https://docs.docker.com/engine/release-notes/#201010

All looks good. 20.10.12 is just a go version bump, which I guess is why it's not got any release notes?

https://github.com/moby/moby/compare/v20.10.11...v20.10.12

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
