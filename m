From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: unmark as broken on darwin
Date: Thu, 12 Aug 2021 08:23:20 +0000
Message-ID: <133535.c897444851@nixpkgs.nixlore.dev>
In-Reply-To: <133535@nixpkgs.nixlore.dev>
References: <133535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133535#issuecomment-897444851
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133535` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

-----

Not exactly sure what the point of asking for an API token is if all it's going to post is... the above, but, well, yes:

    nixpkgs-review pr --post-result 133535

exits with status code 0.

Also, I'm using it every day, so there's that
