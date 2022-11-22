From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.phylogenetics: run full test suite
Date: Tue, 22 Nov 2022 09:02:34 +0000
Message-ID: <202248.c1323327889@nixpkgs.nixlore.dev>
In-Reply-To: <202248@nixpkgs.nixlore.dev>
References: <202248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202248#issuecomment-1323327889
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification. I may have run into some data-race/dead-lock and had to kill the test suite after several minutes.
