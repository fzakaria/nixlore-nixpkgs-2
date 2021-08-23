From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swego: 0.94 -> 0.97
Date: Mon, 23 Aug 2021 06:15:52 +0000
Message-ID: <135363.r735750130@nixpkgs.nixlore.dev>
In-Reply-To: <135363@nixpkgs.nixlore.dev>
References: <135363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135363#pullrequestreview-735750130
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135363#issuecomment-903473815)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135363]$ ./results/swego/bin/swego 
Config File ".Swego" Not Found in "[/home/fabaff]"
Sharing /home/fabaff/.cache/nixpkgs-review/pr-135363 on 0.0.0.0:8080 ...
Sharing private /home/fabaff/.cache/nixpkgs-review/pr-135363/private on 0.0.0.0:8080 ...
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
