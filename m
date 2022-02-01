From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.protobuf: disable broken pythonImportsCheck
Date: Tue, 01 Feb 2022 22:19:58 +0000
Message-ID: <157753.c1027344113@nixpkgs.nixlore.dev>
In-Reply-To: <157753@nixpkgs.nixlore.dev>
References: <157753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157753#issuecomment-1027344113
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @jonringer I couldn't seem to get that to work :disappointed: but I did see something which is similar to your idea in nixpkgs:

https://github.com/NixOS/nixpkgs/blob/efbc723c5eca9f686c75b9239f28b8ef1dadef82/pkgs/development/python-modules/sip/4.x.nix#L31-L32

It doesn't look nearly as nice as what you have, though... Any ideas or suggestions?
