From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corefonts: fix hash mismatch update
Date: Thu, 01 Oct 2020 12:36:59 +0000
Message-ID: <98122.c702104845@nixpkgs.nixlore.dev>
In-Reply-To: <98122@nixpkgs.nixlore.dev>
References: <98122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98122#issuecomment-702104845
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCK @danieldk I just got bitten by this. In fact, this isn't built on Hydra since it's an unfree tarball. Will port this at least to 20.09 and - if needed - to 20.03 as well.
