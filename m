From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.5.4 -> 2.6.1
Date: Sat, 19 Mar 2022 18:33:51 +0000
Message-ID: <149876.c1073059435@nixpkgs.nixlore.dev>
In-Reply-To: <149876@nixpkgs.nixlore.dev>
References: <149876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149876#issuecomment-1073059435
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @rehno-lindeque I see you're updating pytorch in #164712, would it be worth bringing this into your PR?

@austinbutler If I'm not mistaken I think this will be solved by merging #164820 which gets us to cudatoolkit 10.2 independently of the pytorch bump
