From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nginx: Fix off-by-one in DNS resolver heap write
Date: Tue, 25 May 2021 23:27:19 +0000
Message-ID: <124433.c848335813@nixpkgs.nixlore.dev>
In-Reply-To: <124433@nixpkgs.nixlore.dev>
References: <124433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124433#issuecomment-848335813
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` happy, macos 10.15 apart from `devpi-server` and `devpi-client` which hate the sandbox on darwin (#124428)

`nixosTests.nginx` `nixosTests.nginx-etag` `nixosTests.nginx-pubhtml` `nixosTests.nginx-sandbox` `nixosTests.php.fpm`happy, nixos x86_64
