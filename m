From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: nightly 1873 -> 1907, canary 2440 -> 2484
Date: Fri, 12 May 2023 23:57:09 +0000
Message-ID: <225744.c1546446562@nixpkgs.nixlore.dev>
In-Reply-To: <225744@nixpkgs.nixlore.dev>
References: <225744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225744#issuecomment-1546446562
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>How are you building it on your end?

I follow the documentation. Basically, I go in `nixpkgs` folder and do `nix-build -A <pkg>`. I assume it had nothing to do with my end because this is related to `compat-list`. I try a new snapshot. Never ran into this issue with hash changing before.
