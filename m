From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] NetBox 3.6
Date: Tue, 26 Sep 2023 20:54:13 +0000
Message-ID: <257047.c1736288579@nixpkgs.nixlore.dev>
In-Reply-To: <257047@nixpkgs.nixlore.dev>
References: <257047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257047#issuecomment-1736288579
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n0emis done!

I've also updated to [3.6.3](https://github.com/netbox-community/netbox/releases/tag/v3.6.3) that released a few minutes ago, and removed the now unused `fetchpatch` argument.

I've reran both tests, and `nixpkgs-review`, all pass.
