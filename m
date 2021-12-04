From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite ships a systemd service unit with an unreplaced ${prefix} variable
Date: Sat, 04 Dec 2021 14:28:37 +0000
Message-ID: <148538.c986036706@nixpkgs.nixlore.dev>
In-Reply-To: <148538@nixpkgs.nixlore.dev>
References: <148538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148538#issuecomment-986036706
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 1.9.5 (just released): https://github.com/LudovicRousseau/PCSC/commit/88ec131029ba9648a63ca072004e90414d10647e
