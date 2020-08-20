From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: run ExecStartPost as an unprivileged user
Date: Thu, 20 Aug 2020 10:15:34 +0000
Message-ID: <95294.c677509469@nixpkgs.nixlore.dev>
In-Reply-To: <95294@nixpkgs.nixlore.dev>
References: <95294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95294#issuecomment-677509469
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 that's one of the problems with `stateVersion` values that go back too far... hard to find someone with an install still in place :-( So no, this hasn't directly been tested on an old install.
