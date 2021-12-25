From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds using Go from nixpkgs are not bitwise identical to builds using official Go releases
Date: Sat, 25 Dec 2021 21:40:05 +0000
Message-ID: <125198.c1001074594@nixpkgs.nixlore.dev>
In-Reply-To: <125198@nixpkgs.nixlore.dev>
References: <125198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125198#issuecomment-1001074594
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GO_NO_VENDOR_CHECKS` and the like should probably be disabled-by-default and opt-in tbh
