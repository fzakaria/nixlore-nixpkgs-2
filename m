From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hedgedoc: StateDirectory= path is absolute, ignoring
Date: Sun, 05 Nov 2023 21:04:32 +0000
Message-ID: <198250.c1793845352@nixpkgs.nixlore.dev>
In-Reply-To: <198250@nixpkgs.nixlore.dev>
References: <198250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198250#issuecomment-1793845352
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there might be a fix in https://github.com/NixOS/nixpkgs/commit/6cd8da76f9fa62343e22a0cbeda3ade5345901ec to set the `StateDirectory`. Has anybody tested this?
