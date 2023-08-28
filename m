From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: use ctest and skip failing test on macOS
Date: Mon, 28 Aug 2023 05:12:04 +0000
Message-ID: <251849.c1695020627@nixpkgs.nixlore.dev>
In-Reply-To: <251849@nixpkgs.nixlore.dev>
References: <251849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251849#issuecomment-1695020627
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the x86_64-darwin build (which I think is through Rosetta 2), `sw_vers` came up with the following:
```
ProductName:            macOS
ProductVersion:         13.1
BuildVersion:           22C65
```
