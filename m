From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Tue, 01 Aug 2023 01:14:50 +0000
Message-ID: <246203.c1659419206@nixpkgs.nixlore.dev>
In-Reply-To: <246203@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1659419206
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, `nix build 'github:adisbladis/nixpkgs/emacs29#emacs'` succeeds for me on `aarch64-darwin`, including normal startup afterwards. So not sure where the reference above about failures on this arch came from.

My memory was tricking me a bit and I was thinking about https://github.com/NixOS/nixpkgs/issues/127902 which, afaict, pertains only to `emacs-macport`.
I suspect that's what @AndersonTorres was also talking about?
