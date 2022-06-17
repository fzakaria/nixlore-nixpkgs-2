From: "snawaz" <snawaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Fri, 17 Jun 2022 10:57:33 +0000
Message-ID: <171863.c1158756325@nixpkgs.nixlore.dev>
In-Reply-To: <171863@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#issuecomment-1158756325
X-GitHub-Login: snawaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malob 

Looks like the master now seems to have fixed this: 

> gatsby-cli: missing dependency node-gyp-build-optional-packages which need's to be added to node-packages.json.

I also kinda understand how these things work. I'll try to solve my problem in the same way. 🤔
