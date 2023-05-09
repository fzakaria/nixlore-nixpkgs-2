From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Tue, 09 May 2023 16:28:08 +0000
Message-ID: <217768.c1540498454@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1540498454
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see this now using the same flake in a Docker container...
```
Pulling docker image nixpkgs/cachix-flakes ...
Using docker image sha256:4aa2cb389b920b79c02bfccc80e4f5860f146ef0d2974fa9ad123ddc5807873e for nixpkgs/cachix-flakes with digest nixpkgs/cachix-flakes@sha256:d0785ee0c4e5fb34000cb17fcd207f2ba3963d84e9de837ac5da2b9b20039163 ...
```
