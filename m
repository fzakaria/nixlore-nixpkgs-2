From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Fri, 14 Jul 2023 12:08:23 +0000
Message-ID: <243432.c1635770496@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1635770496
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lilyinstarlight, ah, thank you. It's indeed been quite painful to debug this.

Yeah, sorry about that 😅

I've opened #243458 with a better error message and an escape hatch if someone really was trying to generate an empty cache for some reason
