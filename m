From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Conditionally enable ImageMagick PHP extension
Date: Sat, 17 Apr 2021 23:12:11 +0000
Message-ID: <115372.c821900334@nixpkgs.nixlore.dev>
In-Reply-To: <115372@nixpkgs.nixlore.dev>
References: <115372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115372#issuecomment-821900334
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh? Why is this a `disable` option now instead of an `enable` option? I thought the de-facto standard in nixpkgs was to do `enable` options. This starts an annoying inconsistency here
