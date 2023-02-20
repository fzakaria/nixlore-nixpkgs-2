From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] make-initrd-ng: support wrapped executables
Date: Mon, 20 Feb 2023 08:57:11 +0000
Message-ID: <215381.r1305332686@nixpkgs.nixlore.dev>
In-Reply-To: <215381@nixpkgs.nixlore.dev>
References: <215381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215381#pullrequestreview-1305332686
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the last thing this PR needs is a change to the README in `pkgs/build-support/kernel/make-initrd-ng/README.md`. That file outlines what the program does in detail, so it needs to be updated with information about this new behavior.
