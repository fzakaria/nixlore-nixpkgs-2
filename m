From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk3:_3.24.33-2022-03-11_=E2=86=92_3.24.34?=
Date: Sun, 22 May 2022 04:43:34 +0000
Message-ID: <173902.c1133817377@nixpkgs.nixlore.dev>
In-Reply-To: <173902@nixpkgs.nixlore.dev>
References: <173902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173902#issuecomment-1133817377
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: cycle detected in build of '/nix/store/4ckqwg6r3kzmw15iaq3f03jvwnnincng-gtk+3-3.24.34.drv' in the references of output 'dev' from output 'out'
```

The darwin failure looks weird, is that something related to #172616? :thinking:
