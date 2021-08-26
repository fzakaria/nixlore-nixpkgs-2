From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.11 -> 3.0.13
Date: Thu, 26 Aug 2021 09:24:13 +0000
Message-ID: <133543.c906242403@nixpkgs.nixlore.dev>
In-Reply-To: <133543@nixpkgs.nixlore.dev>
References: <133543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133543#issuecomment-906242403
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `systemd-249` does work as is against `gnu-efi-3.0.13`. Tested by applying both `gnu-efi-3.0.13` and `systemd-249` PRs against `nixpkgs/master`.
