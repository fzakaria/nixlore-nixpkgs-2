From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add updateScript to various packages
Date: Wed, 17 May 2023 09:24:19 +0000
Message-ID: <231747.c1551053846@nixpkgs.nixlore.dev>
In-Reply-To: <231747@nixpkgs.nixlore.dev>
References: <231747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231747#issuecomment-1551053846
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched all the `gitUpdater`s to `nix-update-script`, updated the Tor Browser update script and checked that they all still work.
