From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-manager: Use literal newline to fix shell syntax
Date: Fri, 01 Jul 2022 12:40:48 +0000
Message-ID: <179796.c1172304499@nixpkgs.nixlore.dev>
In-Reply-To: <179796@nixpkgs.nixlore.dev>
References: <179796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179796#issuecomment-1172304499
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also serves as nice incentive to prefer `writeShellApplication` to `writeShellScript` where possible.
