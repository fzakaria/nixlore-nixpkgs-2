From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: fix minor typo
Date: Mon, 27 Feb 2023 22:32:57 +0000
Message-ID: <217886.c1447215735@nixpkgs.nixlore.dev>
In-Reply-To: <217886@nixpkgs.nixlore.dev>
References: <217886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217886#issuecomment-1447215735
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`0755` should be the default anyway, so this change should be practically a no-op aside from the missing `0755` directory; is that right?
