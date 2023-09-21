From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dub: 1.30.0 -> 1.33.0
Date: Thu, 21 Sep 2023 06:34:58 +0000
Message-ID: <256166.c1728938496@nixpkgs.nixlore.dev>
In-Reply-To: <256166@nixpkgs.nixlore.dev>
References: <256166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256166#issuecomment-1728938496
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small thing: can you swap the order of commits?  That means there's never a state where Literate doesn't build, which is nice for bisectability.
