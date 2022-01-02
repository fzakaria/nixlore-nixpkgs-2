From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nkdfu: init at 0.1
Date: Sun, 02 Jan 2022 18:37:41 +0000
Message-ID: <150860.r842430690@nixpkgs.nixlore.dev>
In-Reply-To: <150860@nixpkgs.nixlore.dev>
References: <150860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150860#pullrequestreview-842430690
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your port. Now I've to find my Nitrokey again. :grinning: 

You might want to consolidate your commits that are touching `maintainers/maintainer-list.nix` into one and appending the `nkdfu: init at 0.1`-commit (with git rebase).

Otherwise this looks good to merge.
