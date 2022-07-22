From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: fix cross-compilation
Date: Fri, 22 Jul 2022 01:37:59 +0000
Message-ID: <182133.c1192092400@nixpkgs.nixlore.dev>
In-Reply-To: <182133@nixpkgs.nixlore.dev>
References: <182133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182133#issuecomment-1192092400
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I recommend adding `strictDeps = true` as this will make sure the native build fails in the current state.

Added the option. Thanks for the suggestion!
