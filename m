From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NoiseTorch
Date: Sun, 19 Jul 2020 15:48:38 +0000
Message-ID: <93417.c660666422@nixpkgs.nixlore.dev>
In-Reply-To: <93417@nixpkgs.nixlore.dev>
References: <93417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93417#issuecomment-660666422
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who want to try now before the package is merged go build works ok:
```
nix-shell -p go vgo2nix go2nix cmake
make
```
