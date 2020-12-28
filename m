From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next (with gcc 10, binutils 2.34 and autoconf 2.70)
Date: Mon, 28 Dec 2020 19:56:04 +0000
Message-ID: <107783.c751845374@nixpkgs.nixlore.dev>
In-Reply-To: <107783@nixpkgs.nixlore.dev>
References: <107783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107783#issuecomment-751845374
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autoconf update seems to have broken some builds, but only when cross-compiling: https://github.com/NixOS/nixpkgs/pull/106663#issuecomment-751825641
