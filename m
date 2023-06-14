From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackagesFromUsePackage fails at build time
Date: Wed, 14 Jun 2023 03:26:02 +0000
Message-ID: <237559.c1590398908@nixpkgs.nixlore.dev>
In-Reply-To: <237559@nixpkgs.nixlore.dev>
References: <237559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237559#issuecomment-1590398908
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need to stick to `22.11` and simultaneously use a newer revision of the overlay, you can alternatively wait till https://github.com/NixOS/nixpkgs/pull/237675 makes it way into the `22.11` channel.
