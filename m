From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Suppress deprecation warnings on darwin
Date: Thu, 04 Nov 2021 17:01:29 +0000
Message-ID: <144623.c961238274@nixpkgs.nixlore.dev>
In-Reply-To: <144623@nixpkgs.nixlore.dev>
References: <144623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144623#issuecomment-961238274
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi unless I am mistaken, this should keep -Werror and only suppress the deprecation warnings. You can see what they look like here: https://hydra.nixos.org/build/157470323/nixlog/1
