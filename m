From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zchaff: 2004.5.13 -> 2007.3.12, fix coqPackages.smtcoq
Date: Fri, 10 Jun 2022 16:58:33 +0000
Message-ID: <176321.c1152559308@nixpkgs.nixlore.dev>
In-Reply-To: <176321@nixpkgs.nixlore.dev>
References: <176321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176321#issuecomment-1152559308
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint. Can’t you just override the `src` attribute of `cvc4` instead of copying its whole definition?
