From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNugetSource: remove mono from build closure
Date: Thu, 04 May 2023 19:45:37 +0000
Message-ID: <229851.r1413804174@nixpkgs.nixlore.dev>
In-Reply-To: <229851@nixpkgs.nixlore.dev>
References: <229851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229851#pullrequestreview-1413804174
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, got nothing to add other than perhaps suggesting some minor tweaks to the python script (like using Path.glob() and generators instead of list comprehensions).

Reviewed-by: huantianad <huantianad@users.noreply.github.com>
