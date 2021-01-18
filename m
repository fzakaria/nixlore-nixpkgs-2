From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Mon, 18 Jan 2021 02:53:24 +0000
Message-ID: <105739.c761946276@nixpkgs.nixlore.dev>
In-Reply-To: <105739@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#issuecomment-761946276
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think turning docker back on by default was forgotten:
> 
> [#105739 (comment)](https://github.com/NixOS/nixpkgs/pull/105739#discussion_r559244603)
> 
> Also @aanderse's comment from https://github.com/NixOS/nixpkgs/pull/105739/files#r557693150 (especially the one linked in there), which is a good point.

I'll push a fix to enable docker by default again right away.

The other comment I think deserves a follow up PR.
