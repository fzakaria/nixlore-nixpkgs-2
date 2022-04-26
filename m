From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak: CRC errors on keycloak 17.0.1
Date: Tue, 26 Apr 2022 23:43:57 +0000
Message-ID: <170539.c1110352305@nixpkgs.nixlore.dev>
In-Reply-To: <170539@nixpkgs.nixlore.dev>
References: <170539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170539#issuecomment-1110352305
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm able to reproduce the tests, trying on the target server to understand better.
It seems like my precise configuration is preventing the package to be built.

EDIT: can reproduce the test on the server too…
