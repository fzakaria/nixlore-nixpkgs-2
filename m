From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] php73: 7.3.28 -> 7.3.29, php74: 7.4.20 -> 7.4.21, php80: 8.0.7 -> 8.0.8
Date: Thu, 01 Jul 2021 23:38:06 +0000
Message-ID: <128913.c872613304@nixpkgs.nixlore.dev>
In-Reply-To: <128913@nixpkgs.nixlore.dev>
References: <128913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128913#issuecomment-872613304
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` on macos 10.15 & nixos x86_64 doesn't reveal any new failures.

(though `php73Extensions.apcu` and `php73Extensions.apcu_bc` at least proved to be a bit flakey on macos)
