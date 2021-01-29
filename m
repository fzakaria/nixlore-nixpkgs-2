From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 96: ruby-2.6.6: 1 advisory [7.5]
Date: Fri, 29 Jan 2021 22:37:31 +0000
Message-ID: <102893.c770087068@nixpkgs.nixlore.dev>
In-Reply-To: <102893@nixpkgs.nixlore.dev>
References: <102893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102893#issuecomment-770087068
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to affect the webrick gem, which is at least used by riemann-dash (cc @manveru @alyssais @zimbatm) and redmine (cc @aanderse @zimbatm @Stekke).
