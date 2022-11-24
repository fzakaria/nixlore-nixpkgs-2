From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-bug: tweaks; git-bug-migration: init at 0.3.4
Date: Thu, 24 Nov 2022 23:33:16 +0000
Message-ID: <202095.c1326892276@nixpkgs.nixlore.dev>
In-Reply-To: <202095@nixpkgs.nixlore.dev>
References: <202095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202095#issuecomment-1326892276
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! The commit hash for tag ``v0.8.0`` seems to have changed. I get 

```
error: builder for '/nix/store/g5ijspgbk769dii2ci55lx5pzvajc0xf-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/MichaelMure/git-bug/archive/f7b6421bf2ca760fcd61d17ea320e8bbf331783e.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
```
