From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] munt: full refactor
Date: Tue, 01 Feb 2022 20:48:10 +0000
Message-ID: <157718.c1027272529@nixpkgs.nixlore.dev>
In-Reply-To: <157718@nixpkgs.nixlore.dev>
References: <157718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157718#issuecomment-1027272529
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think?

Good idea. I will implement this and also rewrite dosbox-staging (the only reverse dependency I have found).

Also I concentrated all the files in the same directory. It makes more sense and helps upgrades.
