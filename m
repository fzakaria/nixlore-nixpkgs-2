From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: 3.17.1 -> 3.18.2
Date: Tue, 22 Mar 2022 07:47:17 +0000
Message-ID: <165191.r916782366@nixpkgs.nixlore.dev>
In-Reply-To: <165191@nixpkgs.nixlore.dev>
References: <165191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165191#pullrequestreview-916782366
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/165191#issuecomment-1074836809)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-165191]$ ./results/amass/bin/amass 

        .+++:.            :                             .+++.
      +W@@@@@@8        &+W@#               o8W8:      +W@@@@@@#.   oW@@@W#+
     &@#+   .o@##.    .@@@o@W.o@@o       :@@#&W8o    .@#:  .:oW+  .@#+++&#&
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
