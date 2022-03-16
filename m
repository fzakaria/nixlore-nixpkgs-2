From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: move out of firefox directory
Date: Wed, 16 Mar 2022 21:45:05 +0000
Message-ID: <160980.c1069666401@nixpkgs.nixlore.dev>
In-Reply-To: <160980@nixpkgs.nixlore.dev>
References: <160980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160980#issuecomment-1069666401
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I agree that something like `buildMach` (for mozillas mach build system) would be more meaningful than import common.nix.
