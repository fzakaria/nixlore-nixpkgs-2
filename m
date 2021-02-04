From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libqb: 0.17.2 -> 2.0.2
Date: Thu, 04 Feb 2021 10:38:58 +0000
Message-ID: <111800.r583254272@nixpkgs.nixlore.dev>
In-Reply-To: <111800@nixpkgs.nixlore.dev>
References: <111800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111800#pullrequestreview-583254272
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

Result of `nixpkgs-review pr 111800` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- corosync
- libqb
- usbguard

But I'll leave it to @NixOS/nixos-release-managers to (decide to) merge this, since this is probably an API/ABI-breaking update (0.17.2 -> 2.0.2).

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
