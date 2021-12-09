From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: fix http3 configuration
Date: Thu, 09 Dec 2021 11:26:53 +0000
Message-ID: <146917.c989765470@nixpkgs.nixlore.dev>
In-Reply-To: <146917@nixpkgs.nixlore.dev>
References: <146917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146917#issuecomment-989765470
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Header `QUIC-Status` don`t needed. See - https://forum.nginx.org/read.php?21,292938,293039#msg-293039
