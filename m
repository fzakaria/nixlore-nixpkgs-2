From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: missing manpages
Date: Fri, 13 Nov 2020 14:43:12 +0000
Message-ID: <103695.c726802834@nixpkgs.nixlore.dev>
In-Reply-To: <103695@nixpkgs.nixlore.dev>
References: <103695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103695#issuecomment-726802834
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or just remove the line altogether, it should be set by https://github.com/NixOS/nixpkgs/blob/eb64d1518f08dc580780dcf179306606727548cd/pkgs/build-support/setup-hooks/multiple-outputs.sh#L72
