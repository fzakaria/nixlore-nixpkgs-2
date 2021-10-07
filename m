From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fixup sandbox dns resolution failure
Date: Thu, 07 Oct 2021 16:19:44 +0000
Message-ID: <137197.c937946969@nixpkgs.nixlore.dev>
In-Reply-To: <137197@nixpkgs.nixlore.dev>
References: <137197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137197#issuecomment-937946969
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed, I'll split this in two:
 - Nix bump will go here https://github.com/NixOS/nixpkgs/pull/140868
 - and I'll push the regression test in nix itself https://github.com/NixOS/nix/pull/5351
