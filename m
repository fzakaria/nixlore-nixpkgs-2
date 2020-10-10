From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: pass through impure flag
Date: Sat, 10 Oct 2020 09:43:52 +0000
Message-ID: <100136.c706521322@nixpkgs.nixlore.dev>
In-Reply-To: <100136@nixpkgs.nixlore.dev>
References: <100136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100136#issuecomment-706521322
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side remark: The situation around the `nixos-*` tools is somewhat sub-optimal in general, because the various `nix` options have to be kept in sync in several places like this. Would probably benefit from rewriting as a single executable / script.
