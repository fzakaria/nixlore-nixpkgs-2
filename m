From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: use esp-path instead of path when calling bootctl
Date: Thu, 18 Aug 2022 04:59:43 +0000
Message-ID: <187222.r1076698671@nixpkgs.nixlore.dev>
In-Reply-To: <187222@nixpkgs.nixlore.dev>
References: <187222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187222#pullrequestreview-1076698671
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like the old argument is still functional for compatibility, but it's probably best we use the proper argument anyway.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
