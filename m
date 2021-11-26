From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: enable libxcrypt by default
Date: Fri, 26 Nov 2021 08:38:54 +0000
Message-ID: <147468.c979787757@nixpkgs.nixlore.dev>
In-Reply-To: <147468@nixpkgs.nixlore.dev>
References: <147468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147468#issuecomment-979787757
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, the regex [here](https://github.com/NixOS/nixpkgs/blob/27abb57b7fff5c4164de6ec3dd6840177e83a11e/nixos/modules/config/users-groups.nix#L658-L683) should probably get updated to match the new algorithms, maybe.
