From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebkit: 5.212-alpha-01-26-2018 -> 5.212.0-alpha4
Date: Thu, 06 Aug 2020 23:09:30 +0000
Message-ID: <94825.c670234617@nixpkgs.nixlore.dev>
In-Reply-To: <94825@nixpkgs.nixlore.dev>
References: <94825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94825#issuecomment-670234617
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This returns a 404 for me:

```
trying https://github.com/qtwebkit/qtwebkit/archive/qtwebkit-20.09.git.4fe5107376fM.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   150  100   150    0     0    672      0 --:--:-- --:--:-- --:--:--   672
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/54dqiywlv490j37ygz8gl5wd6b3cmgbj-source.drv' failed with exit code 1
```
