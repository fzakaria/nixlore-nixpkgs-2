From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74: 7.4.8 -> 7.4.11
Date: Sat, 03 Oct 2020 15:22:37 +0000
Message-ID: <99376.c703119982@nixpkgs.nixlore.dev>
In-Reply-To: <99376@nixpkgs.nixlore.dev>
References: <99376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99376#issuecomment-703119982
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `x86_64-darwin` I get the output-path `/nix/store/6yx6i0lzaka1x505djaji8nnkdg32jzg-php-with-extensions-7.4.11` for `php74`. I did some basic usage tests, so it should be good to go. Currently testing `php73` on `darwin`, would backport both after that.
