From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: add ruby-3.2
Date: Thu, 12 Jan 2023 22:04:04 +0000
Message-ID: <210252.c1381043733@nixpkgs.nixlore.dev>
In-Reply-To: <210252@nixpkgs.nixlore.dev>
References: <210252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210252#issuecomment-1381043733
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumpled over [Add support for Ruby 3.2 YJIT](https://github.com/bobvanderlinden/nixpkgs-ruby/commit/6d63f96bed170a2e24918dd5e4d0ba159b03b153)
where  [bobvanderlinden](https://github.com/bobvanderlinden/nixpkgs-ruby/commits?author=bobvanderlinden) seems to have solved porting ruby to 3.2.0. Also to enable YJIT one needs rustc.
Thanks for your guys bringing ruby 3.2 to nixos!
