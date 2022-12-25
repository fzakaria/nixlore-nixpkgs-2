From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sun, 25 Dec 2022 13:16:17 +0000
Message-ID: <180469.c1364680834@nixpkgs.nixlore.dev>
In-Reply-To: <180469@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#issuecomment-1364680834
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needs to be updated to 4.37.3 before this should be merged.

4.37.5 now. If this pace of updates is typical, the UI definitely needs to be manually upgradable.

On another note, as I haven't seen any mention of this yet - @LongerHV has a low-level module up on [GitLab](https://gitlab.com/LongerHV/nixos-configuration/-/blob/master/modules/nixos/authelia.nix), which can be extended to add higher-level options but is very useful as-is as well.
