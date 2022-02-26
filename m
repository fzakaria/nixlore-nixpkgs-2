From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ell: 0.46 -> 0.48
Date: Sat, 26 Feb 2022 13:05:41 +0000
Message-ID: <159222.r894406005@nixpkgs.nixlore.dev>
In-Reply-To: <159222@nixpkgs.nixlore.dev>
References: <159222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159222#pullrequestreview-894406005
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay:

> ver 0.48:
> 	Fix issue with memory leaking from ICMPv6 RA.
> 
> ver 0.47:
> 	Fix issue with memory leaking from DHCP leases.
> 	Fix issue with NULL terminating of Base64 encoding.

New version has been released since: https://git.kernel.org/pub/scm/libs/ell/ell.git/tree/ChangeLog?h=0.49

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
