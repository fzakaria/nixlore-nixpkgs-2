From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sydtest: Unbreak by disabling test suite.
Date: Mon, 12 Jun 2023 12:43:43 +0000
Message-ID: <236093.c1587268635@nixpkgs.nixlore.dev>
In-Reply-To: <236093@nixpkgs.nixlore.dev>
References: <236093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236093#issuecomment-1587268635
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NorfairKing I'm not sure if you'd be able to backport it using the automated backporting workflow, but you can definitely just send a PR to `release-23.05` applying the same change.
