From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add virtualHosts.<name>.listenAddresses option
Date: Fri, 20 Aug 2021 14:31:50 +0000
Message-ID: <134008.r735092799@nixpkgs.nixlore.dev>
In-Reply-To: <134008@nixpkgs.nixlore.dev>
References: <134008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134008#pullrequestreview-735092799
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. I suppose you've tested this manually?

You could test a virtual host with loopback only in the nixosTest to confirm.

Reviewed-by: roberth <roberth@users.noreply.github.com>
