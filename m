From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 01 Sep 2020 15:30:14 +0000
Message-ID: <95369.rc481232728@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc476195672@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc476195672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r481232728
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hasura/cli.nix b/pkgs/servers/hasura/cli.nix
> @@ -9,7 +9,7 @@ buildGoModule rec {

Any suggestions where this file would be better? I have no opinion about it.

But I think this PR changes already a lot as it is, so I would merge even without that changed.
