From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: create symlink manually
Date: Mon, 28 Dec 2020 15:26:54 +0000
Message-ID: <107781.c751750327@nixpkgs.nixlore.dev>
In-Reply-To: <107781@nixpkgs.nixlore.dev>
References: <107781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107781#issuecomment-751750327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107781` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.kinfocenter
- libsForQt514.kinfocenter

  1 package built:

- plasma5.kinfocenter (libsForQt5.kinfocenter)

`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.
