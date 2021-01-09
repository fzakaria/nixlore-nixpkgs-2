From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/amdgpu: add option for Display Core support
Date: Sat, 09 Jan 2021 20:45:57 +0000
Message-ID: <107400.r564809669@nixpkgs.nixlore.dev>
In-Reply-To: <107400@nixpkgs.nixlore.dev>
References: <107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107400#pullrequestreview-564809669
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I dont know why I was tagged here. The code looks clean and understandable (except the kernel options themselves, they're like Latin to me - but it doesn't look like defaults are changing, so it's backwards compatible)

I'll stamp an LGTM here but with a big caveat - I'm a noob when it comes to display drivers, I literally nuked my GPU driver on Windows last time I tried to make my discrete GPU work in my laptop. Also I don't have merge rights - and probably for a good reason for now :rofl:

Reviewed-by: vikanezrimaya <vikanezrimaya@users.noreply.github.com>
