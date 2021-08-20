From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel oops in i915 when opening libreoffice
Date: Fri, 20 Aug 2021 09:33:23 +0000
Message-ID: <134934.c902566412@nixpkgs.nixlore.dev>
In-Reply-To: <134934@nixpkgs.nixlore.dev>
References: <134934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134934#issuecomment-902566412
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't really need to be on a 5.10 kernel anyway, so I updated to `linuxPackages_latest` (5.13.11) and there the problem isn't triggered for me.
