From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: split off helper functions into systemd-lib
Date: Wed, 16 Mar 2022 20:04:55 +0000
Message-ID: <164317.r912196672@nixpkgs.nixlore.dev>
In-Reply-To: <164317@nixpkgs.nixlore.dev>
References: <164317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164317#pullrequestreview-912196672
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is just moving internal things to a different file.
It's not a cleanup but serves a purpose as mentioned.
Incremental changes are good.
:heavy_check_mark:  `nixosTests.systemd` still evaluates to the same drv.

Reviewed-by: roberth <roberth@users.noreply.github.com>
