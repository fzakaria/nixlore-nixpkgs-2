From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot: 1.7.0 -> 1.9.0
Date: Sun, 11 Oct 2020 16:46:09 +0000
Message-ID: <98707.c706733065@nixpkgs.nixlore.dev>
In-Reply-To: <98707@nixpkgs.nixlore.dev>
References: <98707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98707#issuecomment-706733065
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.9 suggest calling certbot with `--preconfigured-renewal`, maybe the module should be changed to do that?

cc @domenkozar
