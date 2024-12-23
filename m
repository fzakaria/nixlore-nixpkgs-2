From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Mon, 23 Dec 2024 14:49:16 +0000
Message-ID: <231038.c2559840380@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-2559840380
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Folks. Its better to use openconnect instead of openfortivpn:

Indeed after updating to ubuntu 24.10 my work VPN stopped working. I just switched to running that oneliner instead of the broken NM plugin.
