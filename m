From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: More robust handling of kodi webserver assets
Date: Wed, 13 Apr 2022 20:40:22 +0000
Message-ID: <163966.c1098466653@nixpkgs.nixlore.dev>
In-Reply-To: <163966@nixpkgs.nixlore.dev>
References: <163966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163966#issuecomment-1098466653
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we `fetchpatch` instead so we don't have to maintain this patch in our source tree?

I've had the same reaction and tried it, but the patch doesn't apply cleanly, unfortunately.
