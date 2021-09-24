From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add build option for JPEG XL image format
Date: Fri, 24 Sep 2021 09:56:57 +0000
Message-ID: <139160.c926501303@nixpkgs.nixlore.dev>
In-Reply-To: <139160@nixpkgs.nixlore.dev>
References: <139160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139160#issuecomment-926501303
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, we are above the 5000 reverse dependencies again.. I forgot, that the recent drop occured due to https://github.com/NixOS/nixpkgs/pull/135031, wich is not in `master` yet.

I'm really sorry but could you change the base branch to `staging` again? I don't want to risk stalling the release job set.
