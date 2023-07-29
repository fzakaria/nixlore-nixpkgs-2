From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: start emacs service with the graphical-session
Date: Sat, 29 Jul 2023 11:44:42 +0000
Message-ID: <246008.c1656711931@nixpkgs.nixlore.dev>
In-Reply-To: <246008@nixpkgs.nixlore.dev>
References: <246008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246008#issuecomment-1656711931
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be racy. It just didn't work on my (much slower) laptop with this patch applied.
