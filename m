From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: don't install test binaries
Date: Thu, 08 Apr 2021 19:10:08 +0000
Message-ID: <118818.c816077642@nixpkgs.nixlore.dev>
In-Reply-To: <118818@nixpkgs.nixlore.dev>
References: <118818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118818#issuecomment-816077642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
du -sh /nix/store/3jgj6mi7dpqqfiax81a1x8mv125nrj56-python3.8-pytorch-1.8.1/lib/python3.8/site-packages/torch/test
113M    /nix/store/3jgj6mi7dpqqfiax81a1x8mv125nrj56-python3.8-pytorch-1.8.1/lib/python3.8/site-packages/torch/test
```
