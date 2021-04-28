From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Wed, 28 Apr 2021 08:04:53 +0000
Message-ID: <112823.c828243797@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-828243797
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me!

I'm not aware of any other paths that would need to be added to the list, and since I always use `users.mutableUsers = false`, I wasn't aware of this one either. :)
