From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: re-enable `nixpkgs` option
Date: Sat, 12 Dec 2020 09:50:27 +0000
Message-ID: <98655.c743731789@nixpkgs.nixlore.dev>
In-Reply-To: <98655@nixpkgs.nixlore.dev>
References: <98655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98655#issuecomment-743731789
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with containers: I don't understand the original change in #85570, if you could already use `containers.<name>.config.nixpkgs.pkgs`, what's the point of having `containers.<name>.pkgs`?
