From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux
Date: Fri, 28 Jul 2023 20:00:34 +0000
Message-ID: <245874.c1656249303@nixpkgs.nixlore.dev>
In-Reply-To: <245874@nixpkgs.nixlore.dev>
References: <245874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245874#issuecomment-1656249303
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't `hardware.firmware = [ pkgs.ath10k-firmware ];` what you want instead?
