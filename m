From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ksm: rewrite using systemd-tmpfiles
Date: Fri, 26 Feb 2021 21:04:22 +0000
Message-ID: <114464.r599940067@nixpkgs.nixlore.dev>
In-Reply-To: <114464@nixpkgs.nixlore.dev>
References: <114464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114464#pullrequestreview-599940067
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

don't use`pkgs.lib`, but `lib` directly
