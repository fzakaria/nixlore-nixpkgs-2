From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fnm doesn't work without steam-run
Date: Tue, 22 Nov 2022 19:52:42 +0000
Message-ID: <202401.c1324169513@nixpkgs.nixlore.dev>
In-Reply-To: <202401@nixpkgs.nixlore.dev>
References: <202401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202401#issuecomment-1324169513
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, I just have these aliases:
```
pnpm='steam-run pnpm'
node='steam-run node'
corepack='steam-run corepack'
```
But it feels hacky.
