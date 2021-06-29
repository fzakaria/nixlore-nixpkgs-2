From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: remove if `nix.package` is unstable
Date: Tue, 29 Jun 2021 17:36:09 +0000
Message-ID: <128643.c870787431@nixpkgs.nixlore.dev>
In-Reply-To: <128643@nixpkgs.nixlore.dev>
References: <128643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128643#issuecomment-870787431
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bew, no point, `pkgs.nix` is the default `nix.package` so if it is overlayed the check will still work
