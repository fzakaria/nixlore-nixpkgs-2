From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Tue, 14 Dec 2021 13:07:10 +0000
Message-ID: <141398.c993520916@nixpkgs.nixlore.dev>
In-Reply-To: <141398@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#issuecomment-993520916
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should add this to the release notes, and also mention how this will affect people building with Nix on non-NixOS systems.
