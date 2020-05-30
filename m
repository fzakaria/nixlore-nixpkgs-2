From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nodePackages: Switch to 12.x and 14.x, continue #85764
Date: Sat, 30 May 2020 09:59:58 +0000
Message-ID: <89184.c636308207@nixpkgs.nixlore.dev>
In-Reply-To: <89184@nixpkgs.nixlore.dev>
References: <89184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89184#issuecomment-636308207
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Love it! :+1: 

Since we are regenerating `node-packages.nix`, can we also change hashes from sha1 to sha256? This would fix most of the problems from https://github.com/NixOS/nixpkgs/issues/77238
