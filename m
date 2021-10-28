From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard systemd unit dependencies are broken
Date: Thu, 28 Oct 2021 23:47:02 +0000
Message-ID: <142152.c954303175@nixpkgs.nixlore.dev>
In-Reply-To: <142152@nixpkgs.nixlore.dev>
References: <142152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142152#issuecomment-954303175
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but then we'll have network-online0.target, network-online1.target, network-online2.target ...
