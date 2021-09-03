From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron_{11,12,13,14}: updates
Date: Fri, 03 Sep 2021 03:27:55 +0000
Message-ID: <136531.r745677240@nixpkgs.nixlore.dev>
In-Reply-To: <136531@nixpkgs.nixlore.dev>
References: <136531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136531#pullrequestreview-745677240
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`electron = electron_14;` should be set in `pkgs/development/tools/electron/default.nix`. `element-desktop` should be pinned to `electron_13`.
