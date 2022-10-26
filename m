From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: handle passwords with spaces
Date: Wed, 26 Oct 2022 14:45:15 +0000
Message-ID: <192890.c1292163534@nixpkgs.nixlore.dev>
In-Reply-To: <192890@nixpkgs.nixlore.dev>
References: <192890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192890#issuecomment-1292163534
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't we use `escapeShellArg` for this?
