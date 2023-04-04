From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reorder_python_imports
Date: Tue, 04 Apr 2023 00:42:21 +0000
Message-ID: <223937.c1495182905@nixpkgs.nixlore.dev>
In-Reply-To: <223937@nixpkgs.nixlore.dev>
References: <223937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223937#issuecomment-1495182905
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! I also missed it until I did some grepping. It’s an unfortunate side effect of how the package was named. [This search](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=reorder-python-imports) yields results but it is not intuitive. I don’t think there’s a corresponding ticket to track these kinds of issues


https://github.com/NixOS/nixpkgs/pull/165655#discussion_r835902718  You can see an explicit request to use dashes so I think that packages are supposed to follow that convention
