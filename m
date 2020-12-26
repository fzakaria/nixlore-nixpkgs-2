From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.3 -> 0.10.1
Date: Sat, 26 Dec 2020 21:56:31 +0000
Message-ID: <107643.c751400042@nixpkgs.nixlore.dev>
In-Reply-To: <107643@nixpkgs.nixlore.dev>
References: <107643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107643#issuecomment-751400042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107643` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libmesode
- profanity

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.
