From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.26.2 -> 2.27.0
Date: Fri, 05 Jun 2020 21:20:52 +0000
Message-ID: <89355.c639826115@nixpkgs.nixlore.dev>
In-Reply-To: <89355@nixpkgs.nixlore.dev>
References: <89355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89355#issuecomment-639826115
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no consensus at the moment but I think including it in the OP is useful. `meta.changelog` is hidden in the _files changed_ tab and would need to be interpolated manually.

I also like to include it in the commit message for future ease of reference but that is even more of a quirk.
