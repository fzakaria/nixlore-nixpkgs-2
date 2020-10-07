From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable evaluation broken on Hydra
Date: Wed, 07 Oct 2020 10:59:59 +0000
Message-ID: <99236.c704859641@nixpkgs.nixlore.dev>
In-Reply-To: <99236@nixpkgs.nixlore.dev>
References: <99236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99236#issuecomment-704859641
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Evaluation now really did succeed](https://hydra.nixos.org/eval/1618014) on the main jobset, so I think that _mostly_ concludes this issue:
- Thanks Anders a lot!
- We want the channel to update, but if issues are encountered they'll probably be of a different nature and thus better suited for a separate thread.
- Maybe some more analysis etc. will come in this thread.
