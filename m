From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: build with cryptsetup and cryptsetup-generators"
Date: Sat, 29 Aug 2020 16:31:29 +0000
Message-ID: <96575.c683312572@nixpkgs.nixlore.dev>
In-Reply-To: <96575@nixpkgs.nixlore.dev>
References: <96575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96575#issuecomment-683312572
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting is the last resort. In this case, it is likely also problematic (see https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683103266). There was already some fixing up required to get where we are at now.
