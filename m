From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php74: 7.4.25 -> 7.4.26, php80: 8.0.12 -> 8.0.13
Date: Sun, 28 Nov 2021 01:32:56 +0000
Message-ID: <146488.c980819374@nixpkgs.nixlore.dev>
In-Reply-To: <146488@nixpkgs.nixlore.dev>
References: <146488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146488#issuecomment-980819374
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` passes on nixos x86_64 & aarch64 (emulated) for me.

(also `nixosTests.php{74,80}.{pcre,httpd,fpm}`, `nixosTests.uwsgi`, `nixosTests.wordpress`, `nixosTests.matomo.matomo`, `nixosTests.unit-php`, `nixosTests.dokuwiki`, `nixosTests.mediawiki`, `nixosTests.roundcube` on x86_64)
