From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amberelectric: 1.0.3 -> 1.0.4
Date: Fri, 11 Mar 2022 09:13:30 +0000
Message-ID: <163652.r906948772@nixpkgs.nixlore.dev>
In-Reply-To: <163652@nixpkgs.nixlore.dev>
References: <163652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163652#pullrequestreview-906948772
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` says:

```
error: builder for '/nix/store/wshwyl2d0yz645afqbh1magl3s3md3h1-source.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://sourceforge.net/code-snapshots/git/s/so/sox/code.git/sox-code-42b3557e13e0fe01a83465b672d89faddbe65f49.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/wshwyl2d0yz645afqbh1magl3s3md3h1-source.drv'.
```
