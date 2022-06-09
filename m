From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: backport upstream fix on CRC validation
Date: Thu, 09 Jun 2022 16:37:56 +0000
Message-ID: <177053.c1151357393@nixpkgs.nixlore.dev>
In-Reply-To: <177053@nixpkgs.nixlore.dev>
References: <177053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177053#issuecomment-1151357393
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be a stdenv rebuild and needs to be (quietly) rebased onto the staging/master merge base and retargeted onto staging.
