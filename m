From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 6.2.6 -> 7.0.0
Date: Sun, 01 May 2022 15:24:03 +0000
Message-ID: <171118.c1114265046@nixpkgs.nixlore.dev>
In-Reply-To: <171118@nixpkgs.nixlore.dev>
References: <171118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171118#issuecomment-1114265046
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nvd.nist.gov/vuln/detail/CVE-2022-24735
> The problem is fixed in Redis versions 7.0.0 and 6.2.7

https://nvd.nist.gov/vuln/detail/CVE-2022-24736
> Prior to versions 6.2.7 and 7.0.0...

So we just need to bump stable to 6.2.7 by the looks of it.
