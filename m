From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguard-dnsproxy: init
Date: Sat, 08 Jan 2022 00:45:18 +0000
Message-ID: <153799.c1007845081@nixpkgs.nixlore.dev>
In-Reply-To: <153799@nixpkgs.nixlore.dev>
References: <153799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153799#issuecomment-1007845081
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dnscrypt-proxy2` and `dnsproxy` are already both packages, so I don't think adding a module of the same name can cause any additional confusion, at least. Personally I think it is more confusing to have the module associated with the `dnsproxy` package have a different name.
