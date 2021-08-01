From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail2Ban does not spawn server when using nftables
Date: Sun, 01 Aug 2021 10:15:39 +0000
Message-ID: <129736.c890490348@nixpkgs.nixlore.dev>
In-Reply-To: <129736@nixpkgs.nixlore.dev>
References: <129736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129736#issuecomment-890490348
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a related note, does `fail2ban` work with a custom `nftables` ruleset?

Because I don't see `fail2ban` adding any additional tables / rules to my existing configuration.
