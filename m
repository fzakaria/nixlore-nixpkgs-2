From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtkit: Disable debug logging and fix sd_notify
Date: Mon, 16 Feb 2026 01:51:19 +0000
Message-ID: <180102.c3906053643@nixpkgs.nixlore.dev>
In-Reply-To: <180102@nixpkgs.nixlore.dev>
References: <180102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180102#issuecomment-3906053643
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sd_notify improvement could potentially go upstream @dasj. The debug logging issue was fixed recently in [rtkit 0.14](https://gitlab.freedesktop.org/pipewire/rtkit/-/releases/v0.14). Please see also #470633. Thanks.
