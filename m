From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: explicitly mark broken for failed building apple packages
Date: Thu, 07 Jan 2021 11:04:11 +0000
Message-ID: <108651.c756047872@nixpkgs.nixlore.dev>
In-Reply-To: <108651@nixpkgs.nixlore.dev>
References: <108651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108651#issuecomment-756047872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108651` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- darwin.hfs
- darwin.libauto

Can you also make those packages darwin only?
