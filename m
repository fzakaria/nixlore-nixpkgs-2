From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS channels very slow on IPv6 network
Date: Sun, 19 Feb 2023 14:56:54 +0000
Message-ID: <217137.c1436010166@nixpkgs.nixlore.dev>
In-Reply-To: <217137@nixpkgs.nixlore.dev>
References: <217137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217137#issuecomment-1436010166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the IPv6 server is overloaded?

To my knowledge ipv4 and ipv6 ends up on the same server in the nixos infra, maybe fastly is doing something different but we don't really have insight into that.

Is IPv6 generally working for you? If not are you using a provider like Vodafone which is known for such problems?
