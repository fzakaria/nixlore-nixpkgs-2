From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Zoned Storage libraries + helper executables
Date: Sun, 04 Sep 2022 10:40:19 +0000
Message-ID: <189672.r1095647208@nixpkgs.nixlore.dev>
In-Reply-To: <189672@nixpkgs.nixlore.dev>
References: <189672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189672#pullrequestreview-1095647208
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't use `alejandra` to format code in Nixpkgs. If you need a formatter, consider using `nixpkgs-fmt`. IIRC there's no "official" style reference, so the safest bet for new contributions would be to mimic what's already in Nixpkgs. So, please reformat your code so that it looks in line with other derivations.
