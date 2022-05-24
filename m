From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage: EACCES: permission denied, unlink '/nix/store/...
Date: Tue, 24 May 2022 08:36:37 +0000
Message-ID: <174114.c1135575910@nixpkgs.nixlore.dev>
In-Reply-To: <174114@nixpkgs.nixlore.dev>
References: <174114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174114#issuecomment-1135575910
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running `nix build -L gitlab:Silvers_Gw2/Stats_Frontend/cc5d783abd54e95363410592c390ca6925462262 --keep-failed` but it offers no new information. Replied back upstream:

https://github.com/yarnpkg/yarn/issues/6058#issuecomment-1135572650
