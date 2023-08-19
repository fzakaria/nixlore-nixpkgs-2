From: "keithpl" <keithpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm_crb: probe of MSFT0101:00 failed with error 378
Date: Sat, 19 Aug 2023 16:15:49 +0000
Message-ID: <250166.c1685037356@nixpkgs.nixlore.dev>
In-Reply-To: <250166@nixpkgs.nixlore.dev>
References: <250166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250166#issuecomment-1685037356
X-GitHub-Login: keithpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same exact behavior with 6.4.11 and 6.1.46, however I am using Arch Linux. I imagine this is not a NixOS specific problem.

Edit: likely relevant BZ https://bugzilla.kernel.org/show_bug.cgi?id=217804
