From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esy: init at 0.6.6
Date: Tue, 25 Aug 2020 21:33:56 +0000
Message-ID: <96234.c680281088@nixpkgs.nixlore.dev>
In-Reply-To: <96234@nixpkgs.nixlore.dev>
References: <96234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96234#issuecomment-680281088
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Benefit of the FHS root is the OPAM ecosystem will work without requiring changes to any packages. I do not have an amazing amount of experience with Nix though, so I am unsure what the trade-offs are with this solution. I copied this approach from the flutter compiler.
