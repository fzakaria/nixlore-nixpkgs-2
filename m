From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.18.1.1 -> 0.18.1.2
Date: Sun, 02 Oct 2022 09:45:55 +0000
Message-ID: <194009.c1264598193@nixpkgs.nixlore.dev>
In-Reply-To: <194009@nixpkgs.nixlore.dev>
References: <194009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194009#issuecomment-1264598193
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 monero-gui depends on the source of monero-cli, so this should be updated first.
Right now on master monero-gui is a mash up of two incompatible versions.
