From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Sat, 31 Dec 2022 00:44:09 +0000
Message-ID: <208168.c1368136046@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#issuecomment-1368136046
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should have at least `lib.isStringLike` in the top level since we have `lib.isString`.
