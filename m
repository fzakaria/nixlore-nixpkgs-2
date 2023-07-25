From: "sebkur" <sebkur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: use tor binary shipped by upstream
Date: Tue, 25 Jul 2023 15:23:04 +0000
Message-ID: <245398.c1650051537@nixpkgs.nixlore.dev>
In-Reply-To: <245398@nixpkgs.nixlore.dev>
References: <245398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245398#issuecomment-1650051537
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically I think it should work with the NixOS tor binary too, but I'm not sure that will always stay the case. I'd say the pro of using our upstream binary is that it has actually been tested to work in conjunction with the app.
