From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-doc,nix-plugin: fix by pinning to nix 2.5 (2.6 breaks)
Date: Mon, 14 Mar 2022 12:06:09 +0000
Message-ID: <163951.r908684491@nixpkgs.nixlore.dev>
In-Reply-To: <163951@nixpkgs.nixlore.dev>
References: <163951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163951#pullrequestreview-908684491
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use separate commits. That way ofborg knows what to build. It skipped nix-plugin because it wasn't in the expected place.
