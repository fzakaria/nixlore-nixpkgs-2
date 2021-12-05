From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: 3.15.1 -> 3.15.2
Date: Sun, 05 Dec 2021 20:08:26 +0000
Message-ID: <148758.r823428109@nixpkgs.nixlore.dev>
In-Reply-To: <148758@nixpkgs.nixlore.dev>
References: <148758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148758#pullrequestreview-823428109
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/148758#issuecomment-986291774)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-148758]$ ./results/amass/bin/amass 

        .+++:.            :                             .+++.
      +W@@@@@@8        &+W@#               o8W8:      +W@@@@@@#.   oW@@@W#+
     &@#+   .o@##.    .@@@o@W.o@@o       :@@#&W8o    .@#:  .:oW+  .@#+++&#&
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
