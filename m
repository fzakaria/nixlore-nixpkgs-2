From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create opensnitch nixos module
Date: Fri, 19 Nov 2021 13:10:14 +0000
Message-ID: <118463.c974058545@nixpkgs.nixlore.dev>
In-Reply-To: <118463@nixpkgs.nixlore.dev>
References: <118463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118463#issuecomment-974058545
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done in #132319, so I'm closing this. Please reopen if there's a need to, thanks.

**Edit**: note for people finding this by Googling or what not, the existing module needs the version of `pkgs.opensnitch` that has the systemd unit file, which as of time of writing is only in `nixpkgs-unstable` and not `nixos-21.05`.
