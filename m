From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch: make ipsectools conditionnal
Date: Wed, 02 Jun 2021 09:56:26 +0000
Message-ID: <111636.c852889739@nixpkgs.nixlore.dev>
In-Reply-To: <111636@nixpkgs.nixlore.dev>
References: <111636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111636#issuecomment-852889739
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have cherry-picked it locally to release-21.05 and I see no problems with backporting. As I currently use openvswitch without ipsec, it works around https://github.com/NixOS/nixpkgs/issues/90943 for me.
