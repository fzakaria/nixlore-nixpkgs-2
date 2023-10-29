From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 29 Oct 2023 15:08:00 +0000
Message-ID: <231951.c1784139104@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1784139104
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So either I backport the Triple commit in our LLVM16, either I wait for LLVM17, either we go back to Windows triples.

I think backporting the Triple commit seems fair, but I don't mind waiting for LLVM17 though it's tiring.
