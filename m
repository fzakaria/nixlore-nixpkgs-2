From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add checkRuleset option
Date: Tue, 07 Mar 2023 15:11:57 +0000
Message-ID: <216531.c1458342113@nixpkgs.nixlore.dev>
In-Reply-To: <216531@nixpkgs.nixlore.dev>
References: <216531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216531#issuecomment-1458342113
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `stdenv = gcc9Stdenv;` for lkl for now, that fixes it
