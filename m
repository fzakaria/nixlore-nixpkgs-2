From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: do not use pkgs.extend in nixpkgs
Date: Mon, 30 Nov 2020 13:41:38 +0000
Message-ID: <105452.c735792915@nixpkgs.nixlore.dev>
In-Reply-To: <105452@nixpkgs.nixlore.dev>
References: <105452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105452#issuecomment-735792915
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, this cuts the heap size by 20%! (See the ofborg performance report check)
