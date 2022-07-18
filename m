From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/etcd: refactor, tests and bumps
Date: Mon, 18 Jul 2022 09:44:24 +0000
Message-ID: <146331.r1041529437@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331#pullrequestreview-1041529437
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `passthru` for the tests needs to be moved from `3.3` to `3.5`.
https://github.com/NixOS/nixpkgs/blob/9eddb61dcffc7602a1a88e858d695fad956af89d/pkgs/servers/etcd/3.3.nix#L27
