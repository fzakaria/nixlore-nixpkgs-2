From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: security updates
Date: Wed, 13 Jul 2022 12:29:09 +0000
Message-ID: <179461.c1183161667@nixpkgs.nixlore.dev>
In-Reply-To: <179461@nixpkgs.nixlore.dev>
References: <179461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179461#issuecomment-1183161667
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might have been the case since [2cf9686](https://github.com/NixOS/nixpkgs/commit/2cf96863d1ba53d3e2f58a2be32c1feb045576aa)
> 
> Spinning up an aarch64 server to investigate.

Due to laziness, the version is evaluated by `nix-env -qaP` but sha256 is not.
