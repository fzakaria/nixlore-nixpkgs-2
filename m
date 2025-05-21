From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualisation/lxd: add support for OVS bridges to LXD
Date: Wed, 21 May 2025 13:16:43 +0000
Message-ID: <195818.c2897936842@nixpkgs.nixlore.dev>
In-Reply-To: <195818@nixpkgs.nixlore.dev>
References: <195818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195818#issuecomment-2897936842
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the LXC team as we no longer maintain LXD. 

I'm also closing given it's not been touched in years and has conflicts. If this is still desirable, please resolve the conflicts and re-open. FWIW, Incus should have OVS support out of the box in NixOS.
