From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fslint: init at 2.46
Date: Fri, 10 Jul 2020 07:30:27 +0000
Message-ID: <92833.c656530144@nixpkgs.nixlore.dev>
In-Reply-To: <92833@nixpkgs.nixlore.dev>
References: <92833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92833#issuecomment-656530144
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Installed packages" functionality does not work on nix as it is hardcoded for deb/rpm distros. Do we even want to add support for that?

Everything else works fine for me, the default.nix file might need a little grooming otherwise this is good to go.

Review needed.
