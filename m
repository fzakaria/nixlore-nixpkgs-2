From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docopt-ng: 0.7.2 -> 0.8.1, staticjinja: 4.1.2 -> 4.1.3
Date: Wed, 08 Jun 2022 20:26:30 +0000
Message-ID: <176209.c1150377083@nixpkgs.nixlore.dev>
In-Reply-To: <176209@nixpkgs.nixlore.dev>
References: <176209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176209#issuecomment-1150377083
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses `toPythonApplication` and the update touches "python-modules". I don't think that there is a hard rule on this and there will be plenty of cases were it was done differently.
