From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/heisenbridge: Add to modules-list.nix
Date: Thu, 13 Jan 2022 11:11:51 +0000
Message-ID: <154831.r851570316@nixpkgs.nixlore.dev>
In-Reply-To: <154831@nixpkgs.nixlore.dev>
References: <154831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154831#pullrequestreview-851570316
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yes, this has indeed been forgotten, thank you for adding it. Because we lack a good override mechanism for modules, I just copy (or symlink) the modules out of tree for development.
