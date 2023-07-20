From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: late-bind xdg-utils if broken
Date: Thu, 20 Jul 2023 23:13:47 +0000
Message-ID: <225115.c1644772955@nixpkgs.nixlore.dev>
In-Reply-To: <225115@nixpkgs.nixlore.dev>
References: <225115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225115#issuecomment-1644772955
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, this will break opening URIs through xdg-open, which is meh. Is `xdg-utils` cross really unfixable?
