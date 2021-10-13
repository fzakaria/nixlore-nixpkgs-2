From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pantheon.evince: init
Date: Wed, 13 Oct 2021 16:14:59 +0000
Message-ID: <140828.c942465270@nixpkgs.nixlore.dev>
In-Reply-To: <140828@nixpkgs.nixlore.dev>
References: <140828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140828#issuecomment-942465270
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should not matter, Hydra can build it just fine. Downgrade will not be possible due to libsoup shenanigans (unless backported).
