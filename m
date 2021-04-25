From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-20.09] steamPackages.steam: 1.0.0.69 -> 1.0.0.70
Date: Sun, 25 Apr 2021 02:49:44 +0000
Message-ID: <120554.c826229266@nixpkgs.nixlore.dev>
In-Reply-To: <120554@nixpkgs.nixlore.dev>
References: <120554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120554#issuecomment-826229266
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that LD_PRELOAD syntax was quite right - that's pointing at an entire directory and not a specific .so?
