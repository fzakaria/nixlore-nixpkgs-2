From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: 7.9 -> 8.0
Date: Mon, 15 Feb 2021 08:08:20 +0000
Message-ID: <113128.c779034887@nixpkgs.nixlore.dev>
In-Reply-To: <113128@nixpkgs.nixlore.dev>
References: <113128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113128#issuecomment-779034887
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought so too, but the problem is that not only `mzscheme`, but also `mzred` is impacted from the problem. So hardcoding `mzscheme` is not going to work...
