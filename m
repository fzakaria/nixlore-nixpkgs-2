From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 0.15.0 -> 0.17.0
Date: Wed, 27 Jul 2022 17:18:50 +0000
Message-ID: <182883.c1197068506@nixpkgs.nixlore.dev>
In-Reply-To: <182883@nixpkgs.nixlore.dev>
References: <182883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182883#issuecomment-1197068506
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried reverting to 0.16.0 with no success. There also doesn't appear to be an update to libjxl, so we may wish to hold off merging this until libjxl is updated. I'll also submit an issue if it doesn't already exist about libjxl
failing to compile with libhwy > 0.15.0.
