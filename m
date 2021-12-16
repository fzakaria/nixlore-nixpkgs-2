From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: error: couldn't find the chunk descriptor
Date: Thu, 16 Dec 2021 08:40:53 +0000
Message-ID: <150025.c995556958@nixpkgs.nixlore.dev>
In-Reply-To: <150025@nixpkgs.nixlore.dev>
References: <150025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150025#issuecomment-995556958
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-enter` followed by `nixos-rebuild --install-bootloader` from install media worked. But it didn't work the first time, or on every try after that. How can it be non-deterministic?
