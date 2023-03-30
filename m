From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.31.0 -> 10.12.0
Date: Thu, 30 Mar 2023 23:57:06 +0000
Message-ID: <222113.c1491107568@nixpkgs.nixlore.dev>
In-Reply-To: <222113@nixpkgs.nixlore.dev>
References: <222113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222113#issuecomment-1491107568
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chasecaleb Please give 
```bash
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:johnrichardrinehart/nixpkgs/johnrichardrinehart/fix-postman-linker#postman
```
a try.
