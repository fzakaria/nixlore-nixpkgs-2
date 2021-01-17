From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Sun, 17 Jan 2021 22:16:06 +0000
Message-ID: <105739.c761889807@nixpkgs.nixlore.dev>
In-Reply-To: <105739@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#issuecomment-761889807
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The example above includes `network_speed = 1000; # Mbit/s` because that's also in the official tutorial, but it seems to be either no longer used, or undocumented; I've pointed that out upstream: [hashicorp/nomad#9385 (comment)](https://github.com/hashicorp/nomad/issues/9385#issuecomment-759154171)
> 
> Upstream replied; it's truly obsolete so we should remove it:
> 
>     * [hashicorp/nomad#9385 (comment)](https://github.com/hashicorp/nomad/issues/9385#issuecomment-759443116)
> 
>     * [hashicorp/nomad#9793](https://github.com/hashicorp/nomad/pull/9793)

Removed :)
