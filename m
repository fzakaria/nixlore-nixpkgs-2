From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: 0.11.6 -> 0.11.7
Date: Tue, 19 Jul 2022 19:56:09 +0000
Message-ID: <182087.c1189493544@nixpkgs.nixlore.dev>
In-Reply-To: <182087@nixpkgs.nixlore.dev>
References: <182087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182087#issuecomment-1189493544
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @fabianhjr, I'm sneaking another change just after your review but I figured I'd rather do it now than in a subsequent PR since it is less work.

[Apparently the metals.client property has not been necessary for quite a while now](https://github.com/scalameta/metals/blob/e9bc9b8ed85281e294decf46b8977a3cd1850cb6/website/blog/2020-07-23-configuring-a-client.md)
