From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: mastodon-3.4.4: 2 advisories [9.8]
Date: Fri, 18 Feb 2022 15:50:26 +0000
Message-ID: <160673.c1044734846@nixpkgs.nixlore.dev>
In-Reply-To: <160673@nixpkgs.nixlore.dev>
References: <160673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160673#issuecomment-1044734846
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus That's weird, mastodon is on 3.4.6 since db6600c30147ad6bde737e645db4219d4ee80c0c. For some reason that commit is not listed as in `nixos-unstable`, but when browsing the tree, the update is there? 

https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/servers/mastodon
