From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bind (named) should be reloaded instead of restarted
Date: Tue, 07 Mar 2023 20:26:20 +0000
Message-ID: <220038.c1458822085@nixpkgs.nixlore.dev>
In-Reply-To: <220038@nixpkgs.nixlore.dev>
References: <220038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220038#issuecomment-1458822085
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/NixOS/nixpkgs/blob/2c4fffd77c1e1536b05f0fb9e1a0b9e8338a8c78/nixos/modules/services/networking/bird.nix gives some inspiration on what needs to be done.
