From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Improve overlays section
Date: Fri, 19 Jul 2024 17:41:29 +0000
Message-ID: <255132.c2239743067@nixpkgs.nixlore.dev>
In-Reply-To: <255132@nixpkgs.nixlore.dev>
References: <255132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255132#issuecomment-2239743067
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil also see my approach of the api documentation
https://github.com/NixOS/nixpkgs/pull/325479

The implementation uses.
 `final` `prev`
 
 It should be consistent, and the code was refactored long ago to be consistent in that style.
