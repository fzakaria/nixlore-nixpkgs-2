From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.mkDerivation: New `intermediates` output
Date: Thu, 02 Feb 2023 15:28:12 +0000
Message-ID: <213817.c1413925833@nixpkgs.nixlore.dev>
In-Reply-To: <213817@nixpkgs.nixlore.dev>
References: <213817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213817#issuecomment-1413925833
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not necessarily.  There are other ways to thread the full build to the incremental build, albeit with a worse UX.  See, for example: https://felixspringer.xyz/homepage/blog/incrementalHaskellBuildsWithNix
