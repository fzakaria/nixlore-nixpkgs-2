From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: follow up track/clean/fix broken packages after switch to 12.x and 14.x in #89184
Date: Sat, 30 May 2020 10:52:32 +0000
Message-ID: <89205.c636313775@nixpkgs.nixlore.dev>
In-Reply-To: <89205@nixpkgs.nixlore.dev>
References: <89205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89205#issuecomment-636313775
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know very well the state of dnschain. If migrating hiredis -> node-redis is non-trivial I don't think it will be ever fixed. I guess you can remove the package and the nixos module.
