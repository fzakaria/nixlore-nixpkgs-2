From: "williballenthin" <williballenthin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.37.2 -> 3.38.0
Date: Sat, 02 Apr 2022 19:52:39 +0000
Message-ID: <166960.c1086711430@nixpkgs.nixlore.dev>
In-Reply-To: <166960@nixpkgs.nixlore.dev>
References: <166960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166960#issuecomment-1086711430
X-GitHub-Login: williballenthin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/user/.cache/nixpkgs-review/rev-7e387dd41d831e58e7d5b1fcdef1795227695525/build.nix
[0/45496 built, 1/0/26904 copied (0.0/136520.6 MiB), 21.8/56482.3 MiB DL]
[...]
```

I'm not going to be able to run all of these builds, or even download the requisite sources/binaries (136GB). Please let me know if there are any steps I can take to demonstrate the build otherwise.
