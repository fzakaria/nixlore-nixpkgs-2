From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: move out of python3.pkgs
Date: Tue, 02 May 2023 18:39:28 +0000
Message-ID: <225195.c1531964478@nixpkgs.nixlore.dev>
In-Reply-To: <225195@nixpkgs.nixlore.dev>
References: <225195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225195#issuecomment-1531964478
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't figure out how to make the `updateScript` work again with these changes. Since `buildbot-pkg` is no longer externally visible, I can't tell `nix-update` to update it.
