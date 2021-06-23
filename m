From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shells installed via Nix are not included in `/etc/shells`
Date: Wed, 23 Jun 2021 16:25:10 +0000
Message-ID: <127924.c866983752@nixpkgs.nixlore.dev>
In-Reply-To: <127924@nixpkgs.nixlore.dev>
References: <127924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127924#issuecomment-866983752
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading your reply I did just realize that I do have `programs.fish.enable = true;` set via home-manager, and not through the regular NixOS system configuration. Would that make any difference?
