From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2-unwrapped: unstable-2022-04-18 -> unstable-2022-04-21
Date: Thu, 21 Apr 2022 14:32:07 +0000
Message-ID: <169550.c1105298081@nixpkgs.nixlore.dev>
In-Reply-To: <169550@nixpkgs.nixlore.dev>
References: <169550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169550#issuecomment-1105298081
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 Add it to [passthru.tests](https://nixos.org/manual/nixpkgs/stable/#var-meta-tests) for the unwrapped one, though maybe that is a little circular? Do we need the unwrapped one to be a top-level attribute?
