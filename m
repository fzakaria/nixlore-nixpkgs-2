From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Wed, 30 Jun 2021 10:27:52 +0000
Message-ID: <111616.c871283711@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-871283711
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For x86_64-linux it is `/nix/store/q704cmhdlmcx9apmia16mbwh9pyig26v-stdenv-bootstrap-tools` and I got the following content-hashes:
```
[nix-shell:~/result/on-server]$ sha256sum  *
e06c0fc1dccc350c624608036d3e4015bab805727065a4169ecd45d013c41c60  bootstrap-tools.tar.xz
10ccc09257787de2813351cdf5448dcc8785912be96298b36431574eb67440b4  busybox
```
