From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage causing overeager layer invalidation due to mtime
Date: Mon, 18 Sep 2023 04:32:49 +0000
Message-ID: <254421.c1722740961@nixpkgs.nixlore.dev>
In-Reply-To: <254421@nixpkgs.nixlore.dev>
References: <254421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254421#issuecomment-1722740961
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pretty simple implementation [here](https://github.com/NixOS/nixpkgs/pull/255396), but I don't have access to a Linux machine and I have to test first. I might spend some time next weekend, but @daniel-sampliner , if you want to you can take over the branch :).
