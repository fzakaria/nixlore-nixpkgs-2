From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: apply patch for missing declarations
Date: Sat, 02 Apr 2022 18:11:41 +0000
Message-ID: <166922.r929592754@nixpkgs.nixlore.dev>
In-Reply-To: <166922@nixpkgs.nixlore.dev>
References: <166922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166922#pullrequestreview-929592754
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This particular patch doesn't seem to be backported on fedora ([rawhide, package maintained by upstream devs](https://src.fedoraproject.org/rpms/wireplumber/tree/)) but it is merged into the upstream master branch so I see no issue with it if it does indeed fix a regression for us.

Reviewed-by: jansol <jansol@users.noreply.github.com>
