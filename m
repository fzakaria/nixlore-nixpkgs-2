From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: 5.30.3 -> 5.32.0
Date: Sun, 09 Aug 2020 17:24:12 +0000
Message-ID: <95012.c671078756@nixpkgs.nixlore.dev>
In-Reply-To: <95012@nixpkgs.nixlore.dev>
References: <95012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95012#issuecomment-671078756
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perldevel` at 5.33.0 is not supported by the upstream `perl-cross` yet.  I'm inclined to set `perldevel` to 5.32.0 until support is available, as in the original PR?
