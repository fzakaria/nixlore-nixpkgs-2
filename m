From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: Alleviate race in scripted test
Date: Wed, 25 Nov 2020 19:51:00 +0000
Message-ID: <104923.c733916167@nixpkgs.nixlore.dev>
In-Reply-To: <104923@nixpkgs.nixlore.dev>
References: <104923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104923#issuecomment-733916167
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun, that's a different failure. I don't _think_ it's related.

@ofborg test networking.networkd.virtual networking.scripted.virtual
