From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: Only add `_file`-key if position of `args.modules` is actually know to the evaluator
Date: Mon, 19 Jul 2021 00:30:00 +0000
Message-ID: <130570.c882143001@nixpkgs.nixlore.dev>
In-Reply-To: <130570@nixpkgs.nixlore.dev>
References: <130570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130570#issuecomment-882143001
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, it finished building, so I can confirm that this fixes the issue.
