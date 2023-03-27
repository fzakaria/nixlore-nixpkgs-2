From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: fixup, older npm + disable stripDebug
Date: Mon, 27 Mar 2023 05:41:16 +0000
Message-ID: <220246.c1484527953@nixpkgs.nixlore.dev>
In-Reply-To: <220246@nixpkgs.nixlore.dev>
References: <220246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220246#issuecomment-1484527953
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i just checked on nixos-22.05 where plausible still builds and `nix-build -A nixosTests.plausible` fails as well
