From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpx: 1.0.8 -> 1.0.9
Date: Tue, 01 Jun 2021 12:30:49 +0000
Message-ID: <125209.r673011192@nixpkgs.nixlore.dev>
In-Reply-To: <125209@nixpkgs.nixlore.dev>
References: <125209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125209#pullrequestreview-673011192
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125209#issuecomment-852083952)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-125209]$ echo discourse.nixos.org | ./results/httpx/bin/httpx -tech-detect

    __    __  __       _  __
   / /_  / /_/ /_____ | |/ /
  / __ \/ __/ __/ __ \|   /
 / / / / /_/ /_/ /_/ /   |
/_/ /_/\__/\__/ .___/_/|_|
             /_/              v1.0.9

                projectdiscovery.io

Use with caution. You are responsible for your actions
Developers assume no liability and are not responsible for any misuse or damage.
https://discourse.nixos.org [Discourse,Ruby on Rails]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
