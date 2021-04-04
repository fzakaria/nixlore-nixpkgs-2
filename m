From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supertag: init at 0.1.4
Date: Sun, 04 Apr 2021 21:08:32 +0000
Message-ID: <118458.c813099498@nixpkgs.nixlore.dev>
In-Reply-To: <118458@nixpkgs.nixlore.dev>
References: <118458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118458#issuecomment-813099498
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: I have limited the supported platforms to `i686-linux` and `x86_64-linux`. I am not able to test other architectures and there seems to be complications with FUSE regarding macOS, [as the documentation says](https://nixos.org/manual/nixpkgs/unstable/#sec-fuse).
