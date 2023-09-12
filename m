From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password-gui gray screen on start
Date: Tue, 12 Sep 2023 03:34:06 +0000
Message-ID: <254640.c1714911295@nixpkgs.nixlore.dev>
In-Reply-To: <254640@nixpkgs.nixlore.dev>
References: <254640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254640#issuecomment-1714911295
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@savannidgerinel you are amazing!

```shell
cd /home/dustin/.config/1Password/Partitions/1password/GPUCache
rm *
```

Fixed the issue!
