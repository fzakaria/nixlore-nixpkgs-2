From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 245.6 -> 245.7
Date: Wed, 05 Aug 2020 06:06:13 +0000
Message-ID: <94681.c668999445@nixpkgs.nixlore.dev>
In-Reply-To: <94681@nixpkgs.nixlore.dev>
References: <94681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94681#issuecomment-668999445
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This reverts the temporary revert from https://github.com/NixOS/nixpkgs/pull/94699.~~

We'd need to first merge the revert from master into staging, to properly rebase this. Let's just undo the revert once this has trickled through staging.
