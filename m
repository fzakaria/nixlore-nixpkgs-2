From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plik: 1.3.4 -> 1.3.5
Date: Tue, 15 Feb 2022 20:37:30 +0000
Message-ID: <159685.c1040768743@nixpkgs.nixlore.dev>
In-Reply-To: <159685@nixpkgs.nixlore.dev>
References: <159685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159685#issuecomment-1040768743
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version is not reported correctly by the binary.
```session
$ ./results/plik/bin/plik --version
Plik client v0.0.0
```

And another package version is defined in `default.nix`
