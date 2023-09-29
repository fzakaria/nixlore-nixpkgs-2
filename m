From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-goblins: init at 0.11.0
Date: Fri, 29 Sep 2023 23:10:48 +0000
Message-ID: <258104.c1741571362@nixpkgs.nixlore.dev>
In-Reply-To: <258104@nixpkgs.nixlore.dev>
References: <258104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258104#issuecomment-1741571362
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tests do not compile on aarch64-linux and do not succeed on darwin. Perhaps disable them on these platforms?
