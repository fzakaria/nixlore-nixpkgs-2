From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 4.3.1 -> 4.3.2
Date: Fri, 22 Jan 2021 13:02:33 +0000
Message-ID: <110475.r574238480@nixpkgs.nixlore.dev>
In-Reply-To: <110475@nixpkgs.nixlore.dev>
References: <110475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110475#pullrequestreview-574238480
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110475#issuecomment-765381815)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110475]$ ./results/googler/bin/googler 
Please initiate a query.
googler (? for help) nixos

 1.  Download
     https://nixos.org/download.html
     Download. Nix. Current version. 2.3.10. Quick install; Verify ...

     1a. Download
         https://nixos.org/download.html
         Download. Nix. Current version. 2.3.10. Quick install; Verify ...
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
