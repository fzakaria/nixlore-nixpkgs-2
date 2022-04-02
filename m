From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cvc5: init at 1.0.0 & symfpu: init at 8fbe139b
Date: Sat, 02 Apr 2022 21:33:04 +0000
Message-ID: <166740.c1086728006@nixpkgs.nixlore.dev>
In-Reply-To: <166740@nixpkgs.nixlore.dev>
References: <166740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166740#issuecomment-1086728006
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh :(

```
builder for '/nix/store/8c4nzpga5xz8aik9av3rhdaiwp0l24g4-source.drv' failed with exit code 1; last 8 log lines:
  
  trying https://github.com/martin-cs/symfpu/archive/unstable-2019-05-17.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
  100   137  100   137    0     0   1797      0 --:--:-- --:--:-- --:--:--  1802
    0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404
  error: cannot download source from any mirror
```
