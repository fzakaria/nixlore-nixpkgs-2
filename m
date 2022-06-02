From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X server segfaults on start after updating to 22.05
Date: Thu, 02 Jun 2022 19:34:40 +0000
Message-ID: <175982.c1145263521@nixpkgs.nixlore.dev>
In-Reply-To: <175982@nixpkgs.nixlore.dev>
References: <175982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175982#issuecomment-1145263521
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's almost surely https://github.com/NixOS/nixpkgs/issues/170856

On 22.05 that should be ~fixed~ worked around by PR #175320.
