From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard client unstoppable?
Date: Sat, 23 Jan 2021 05:03:20 +0000
Message-ID: <110559.c765867996@nixpkgs.nixlore.dev>
In-Reply-To: <110559@nixpkgs.nixlore.dev>
References: <110559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110559#issuecomment-765867996
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the `wg-quick` is the way to go. It is stopable and properly setup connection and route.
