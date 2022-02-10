From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: init at 0.5.6
Date: Thu, 10 Feb 2022 11:23:07 +0000
Message-ID: <158229.c1034803266@nixpkgs.nixlore.dev>
In-Reply-To: <158229@nixpkgs.nixlore.dev>
References: <158229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158229#issuecomment-1034803266
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version introduced some ObjC code which breaks the Darwin build. I have yet to figure out a working fix for this :frowning:.

![Bildschirmfoto von 2022-02-10 12-20-29](https://user-images.githubusercontent.com/23431373/153397255-ea33317c-bd89-4e64-a801-7fa6d131b404.png)

Edit: I found a fix & submitted a PR, waiting for upstream's response.
