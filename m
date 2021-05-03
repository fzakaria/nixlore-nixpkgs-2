From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespeed-cli: 1.0.7 -> 1.0.8
Date: Mon, 03 May 2021 06:37:28 +0000
Message-ID: <121325.r650111379@nixpkgs.nixlore.dev>
In-Reply-To: <121325@nixpkgs.nixlore.dev>
References: <121325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121325#pullrequestreview-650111379
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121325#issuecomment-831053858)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121325]$ ./results/librespeed-cli/bin/librespeed-cli 
Retrieving server list from https://librespeed.org/backend-servers/servers.php
Selecting the fastest server based on ping
^C
                                                                                                                                                                                        
[...]                
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
