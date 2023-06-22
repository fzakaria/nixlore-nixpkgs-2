From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Thu, 22 Jun 2023 09:15:01 +0000
Message-ID: <238990.c1602295138@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1602295138
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems to happen on python3.11.4 on `x86_64/aargh64-darwin`.
For example, pysimplegui in https://hydra.nixos.org/build/224592959 and async-tkinter-loop in https://github.com/NixOS/nixpkgs/pull/235802/checks?check_run_id=14432073030
