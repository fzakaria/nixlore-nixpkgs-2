From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [DRAFT] nocodb: init at 0.84.1
Date: Tue, 19 Apr 2022 15:16:59 +0000
Message-ID: <153749.c1102779561@nixpkgs.nixlore.dev>
In-Reply-To: <153749@nixpkgs.nixlore.dev>
References: <153749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153749#issuecomment-1102779561
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this could also be part of nodePackages.

I tried it, added  `nocodb` to `node-packages.json` file. After successfull build, there is no binary in `./result/bin`. Not exactly sure if its a possible way to build this package?
