From: "lorenzomormina" <lorenzomormina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mistake in cinnamon.nix
Date: Mon, 14 Nov 2022 07:48:16 +0000
Message-ID: <201078.c1313225850@nixpkgs.nixlore.dev>
In-Reply-To: <201078@nixpkgs.nixlore.dev>
References: <201078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201078#issuecomment-1313225850
X-GitHub-Login: lorenzomormina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I can add the correct package in `environment.systemPackages` and remove xed with `environment.cinnamon.excludePackages`
