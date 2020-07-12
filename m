From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: use udev rules from $lib if present, otherwise $out
Date: Sun, 12 Jul 2020 15:01:11 +0000
Message-ID: <93006.c657233509@nixpkgs.nixlore.dev>
In-Reply-To: <93006@nixpkgs.nixlore.dev>
References: <93006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93006#issuecomment-657233509
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also be fine with this being `$out` all the time, but `$bin` clearly sounds wrong.
