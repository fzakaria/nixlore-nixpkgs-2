From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: 23.0.3 -> 23.1.1
Date: Sun, 28 May 2023 14:35:42 +0000
Message-ID: <233220.c1566159020@nixpkgs.nixlore.dev>
In-Reply-To: <233220@nixpkgs.nixlore.dev>
References: <233220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233220#issuecomment-1566159020
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

✅  fixed evaluation of the `darwin-tested` jobset: `nix-instantiate pkgs/top-level/release.nix -A darwin-tested --system x86_64-darwin`
