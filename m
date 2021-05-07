From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Fri, 07 May 2021 01:32:10 +0000
Message-ID: <121758.c833993082@nixpkgs.nixlore.dev>
In-Reply-To: <121758@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#issuecomment-833993082
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the nixos module, we could override the package to not replace the /etc/amazon/ssm path and copy those default templates via environment.etc

This sounds like a pretty good middle ground to me.
