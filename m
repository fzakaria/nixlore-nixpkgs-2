From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvswitch: 2.17.2 -> 3.0.1; openvswitch-lts: 2.5.12 -> 2.17.3
Date: Sun, 20 Nov 2022 12:33:55 +0000
Message-ID: <202038.c1321121503@nixpkgs.nixlore.dev>
In-Reply-To: <202038@nixpkgs.nixlore.dev>
References: <202038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202038#issuecomment-1321121503
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
❯ diff pkgs/os-specific/linux/openvswitch/*.nix
21c21
<   version = "3.0.1";
---
>   version = "2.17.3";
28c28
<     hash = "sha256-5KEXFtCRn1syOSKLMrrcEJtWGl/maLlUfhQ7CxlbvWg=";
---
>     hash = "sha256-RGgR/JGuJFzDGQSmk3H7C/BEb3sk6yOaA320ADUwEcA=";
86d85
<
