From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-darwin boost159 - fail to build
Date: Thu, 14 Oct 2021 07:28:16 +0000
Message-ID: <136643.c943088847@nixpkgs.nixlore.dev>
In-Reply-To: <136643@nixpkgs.nixlore.dev>
References: <136643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136643#issuecomment-943088847
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are both MacBook Air devices with the M1 chipset.
But now that you mention it: It could be that the older device might have an outdated nix version that was installed via Rosetta 2 and as such would technically not be aarch64-darwin.

Is there any way to check this?
