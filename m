From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: enable p11kit on linux
Date: Sun, 06 Mar 2022 10:17:45 +0000
Message-ID: <161995.c1059933683@nixpkgs.nixlore.dev>
In-Reply-To: <161995@nixpkgs.nixlore.dev>
References: <161995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161995#issuecomment-1059933683
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running it on Linux for a while now with our corporate VPN and Yubikey auth. Seems to be working completely fine, and p11-kit is already in the closure for GnuTLS anyway.
