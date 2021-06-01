From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: fix build
Date: Tue, 01 Jun 2021 17:40:37 +0000
Message-ID: <125245.c852320978@nixpkgs.nixlore.dev>
In-Reply-To: <125245@nixpkgs.nixlore.dev>
References: <125245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125245#issuecomment-852320978
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even weirder, the ubuntu instructions say:

```
sudo apt-get -y install [...] zip [...]
```

But the fedora ones say

```
sudo dnf -y install [...] p7zip [...]
```
