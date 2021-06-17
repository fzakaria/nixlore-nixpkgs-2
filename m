From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.16.0 -> 1.17.4
Date: Thu, 17 Jun 2021 19:50:06 +0000
Message-ID: <127214.c863518604@nixpkgs.nixlore.dev>
In-Reply-To: <127214@nixpkgs.nixlore.dev>
References: <127214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127214#issuecomment-863518604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is technically an unstable release but I guess it makes sense to bump this since 1.16 is buggy. It would allow us to close https://github.com/NixOS/nixpkgs/pull/127120

Some interesting changes: most importantly, Meson port. But we can handle that later too.

- https://cairographics.org/news/cairo-1.17.4/
- https://cairographics.org/news/cairo-1.17.2/
