From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.9.5 -> 1.9.14
Date: Sat, 26 Mar 2022 04:43:06 +0000
Message-ID: <165769.c1079602265@nixpkgs.nixlore.dev>
In-Reply-To: <165769@nixpkgs.nixlore.dev>
References: <165769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165769#issuecomment-1079602265
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest putting the following in the let block and referencing them 
 ```
gradle = gradle_6;
jdk = jdk11;
```
