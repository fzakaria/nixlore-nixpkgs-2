From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft: 0.6.4 -> 0.6.5
Date: Wed, 30 Aug 2023 00:19:05 +0000
Message-ID: <252222.c1698310499@nixpkgs.nixlore.dev>
In-Reply-To: <252222@nixpkgs.nixlore.dev>
References: <252222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252222#issuecomment-1698310499
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to test this, and it did build correctly, but when I tried to have it compile a hello world, it threw an error about a missing dependency called `lex`.
![Screenshot_20230829_201851](https://github.com/NixOS/nixpkgs/assets/3945538/5587672b-48bd-4198-ab05-ead97e99c6c8)
