From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neochat / spectral cleanups
Date: Sun, 27 Dec 2020 11:11:01 +0000
Message-ID: <107700.c751454447@nixpkgs.nixlore.dev>
In-Reply-To: <107700@nixpkgs.nixlore.dev>
References: <107700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107700#issuecomment-751454447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107700` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- libsForQt5.kquickimageedit (libsForQt515.kquickimageedit)
- libsForQt512.kquickimageedit
- libsForQt514.kquickimageedit
- neochat

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.
