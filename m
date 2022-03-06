From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: init at unstable-2022-03-02
Date: Sun, 06 Mar 2022 17:09:30 +0000
Message-ID: <162663.c1060000945@nixpkgs.nixlore.dev>
In-Reply-To: <162663@nixpkgs.nixlore.dev>
References: <162663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162663#issuecomment-1060000945
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but those are already named "sourcehut":

```
$ nix search nixpkgs sourcehut

* legacyPackages.x86_64-linux.sourcehut.buildsrht (0.75.2)
  Continuous integration service for the sr.ht network

* legacyPackages.x86_64-linux.sourcehut.coresrht (0.68.14)
  Core modules for sr.ht

...
```

So I'd like to keep both strings somewhere
