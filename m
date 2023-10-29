From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Simplify `mkDerivation`
Date: Sun, 29 Oct 2023 07:41:50 +0000
Message-ID: <176380.c1784024269@nixpkgs.nixlore.dev>
In-Reply-To: <176380@nixpkgs.nixlore.dev>
References: <176380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176380#issuecomment-1784024269
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to make other `mkDerivation`s overridable, and it seems like `makeOverlayable` could do just that. Why was it removed and can we revert the change?
