From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build clang package with PGO
Date: Fri, 30 Dec 2022 23:16:57 +0000
Message-ID: <208188.c1368120536@nixpkgs.nixlore.dev>
In-Reply-To: <208188@nixpkgs.nixlore.dev>
References: <208188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208188#issuecomment-1368120536
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the community explicitly made the decision to turn off PGO in GCC in order to have proper reproducibility: https://github.com/NixOS/nixpkgs/pull/112928
