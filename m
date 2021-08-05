From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/zinputrc points to non-existant store path
Date: Thu, 05 Aug 2021 14:53:27 +0000
Message-ID: <132732.c893524121@nixpkgs.nixlore.dev>
In-Reply-To: <132732@nixpkgs.nixlore.dev>
References: <132732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132732#issuecomment-893524121
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah sorry that was why I was testing with 21.05. It is not planned to backport the commit at any time.

I checked the code and I don't see how that would happen, apart from having something to do with flakes.
Since my knowledge about flakes is rather limited, I'll have to research that and ask other people who are more experienced.
