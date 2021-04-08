From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dtc: add yaml support and enable tests
Date: Thu, 08 Apr 2021 15:46:16 +0000
Message-ID: <118700.c815929664@nixpkgs.nixlore.dev>
In-Reply-To: <118700@nixpkgs.nixlore.dev>
References: <118700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118700#issuecomment-815929664
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`crosvm` is fixed. Can you check if upstream allows later versions of the GPL and clarify metadata accordingly?

Result of `nixpkgs-review pr 118700` [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odroid-xu3-bootloader

  9 packages built:

- bareboxTools
- crosvm
- diffoscope
- dtc
- fwts
- python38Packages.libfdt
- python39Packages.libfdt
- spike
- ubootTools
