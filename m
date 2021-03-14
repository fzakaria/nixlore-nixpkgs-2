From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: adding ability to disable X11 support
Date: Sun, 14 Mar 2021 22:13:20 +0000
Message-ID: <116301.r611743392@nixpkgs.nixlore.dev>
In-Reply-To: <116301@nixpkgs.nixlore.dev>
References: <116301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116301#pullrequestreview-611743392
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please set `x11Support = false` for `imagemagick_light` (in `all-packages.nix`).
