From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Fri, 07 Jul 2023 22:59:09 +0000
Message-ID: <240982.c1626344191@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1626344191
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moreover, switch-to-configuration seems to be breaking connections when you have SIIT & NAT64 on the same machine in the same instance.
