From: "natecraddock" <natecraddock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.7.0
Date: Wed, 15 Mar 2023 22:12:39 +0000
Message-ID: <187403.c1470914725@nixpkgs.nixlore.dev>
In-Reply-To: <187403@nixpkgs.nixlore.dev>
References: <187403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187403#issuecomment-1470914725
X-GitHub-Login: natecraddock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to point out that zf 0.8.0 is now released :)

Also, I did some testing regarding the above conversation about release-fast vs release-safe, and it should be fine to use release-safe. There is a tiny performance difference, but nothing that should actually matter in practice.
