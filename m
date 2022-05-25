From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: needs xdg-user-dirs
Date: Wed, 25 May 2022 18:00:14 +0000
Message-ID: <173599.c1137652150@nixpkgs.nixlore.dev>
In-Reply-To: <173599@nixpkgs.nixlore.dev>
References: <173599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173599#issuecomment-1137652150
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense to add `xdg-user-dirs` to `esphome` or wrap `platformio` to include `xdg-user-dirs`?

Could you also please test it again as #173670 got merged which bumped `platformio`'s major version. Thanks a lot!
