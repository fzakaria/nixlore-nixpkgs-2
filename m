From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: use dummy store for XML conversion
Date: Thu, 19 Jan 2023 20:58:05 +0000
Message-ID: <211648.c1397602807@nixpkgs.nixlore.dev>
In-Reply-To: <211648@nixpkgs.nixlore.dev>
References: <211648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211648#issuecomment-1397602807
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this urgent? if #211598 lands we're going to remove optionsXML and the stylesheets that process it before too long, and that should also obviate the need for nix here
