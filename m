From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope is old and broken
Date: Mon, 13 Jul 2020 13:06:10 +0000
Message-ID: <93058.c657548796@nixpkgs.nixlore.dev>
In-Reply-To: <93058@nixpkgs.nixlore.dev>
References: <93058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93058#issuecomment-657548796
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this help: https://github.com/NixOS/nixpkgs/pull/93064

Test with `nix-shell -p nixpkgs-review --run "nixpkgs-review 93064"`
