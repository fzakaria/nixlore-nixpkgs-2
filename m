From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods-bin: init at 2022.12
Date: Tue, 21 Mar 2023 16:47:08 +0000
Message-ID: <222210.c1478228236@nixpkgs.nixlore.dev>
In-Reply-To: <222210@nixpkgs.nixlore.dev>
References: <222210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222210#issuecomment-1478228236
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound confirmed fixed :+1:  (Running without the `aoss` wrapper workaround)

```sh
nix shell '.?ref=wegank/rigsofrods-bin#rigsofrods-bin' -c RoR
```
