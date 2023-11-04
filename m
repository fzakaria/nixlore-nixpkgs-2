From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32b NVIDIA Prime failure
Date: Sat, 04 Nov 2023 03:00:33 +0000
Message-ID: <207918.c1793317040@nixpkgs.nixlore.dev>
In-Reply-To: <207918@nixpkgs.nixlore.dev>
References: <207918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207918#issuecomment-1793317040
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorrect id
```nix
nvidiaBusId = "PCI:35:0:0";
```
Should work
