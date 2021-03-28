From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sun, 28 Mar 2021 18:47:15 +0000
Message-ID: <116826.c808940787@nixpkgs.nixlore.dev>
In-Reply-To: <116826@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#issuecomment-808940787
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116826` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- audacious
- gjay
- libexsid
- libsidplayfp
- qmplay2
- sidplayfp
- xa

---

Result of `nixpkgs-review pr 116826` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- libexsid
- libsidplayfp
- sidplayfp
- xa

Executes fine with out123 dummy driver, obviously no sound output. Recordings play fine in an audio player.

![grafik](https://user-images.githubusercontent.com/23431373/114660657-f9650580-9cf5-11eb-8c6a-61b0c69d46b7.png)
