From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpx: 1.0.7 -> 1.0.8
Date: Fri, 28 May 2021 07:42:30 +0000
Message-ID: <124731.r671019714@nixpkgs.nixlore.dev>
In-Reply-To: <124731@nixpkgs.nixlore.dev>
References: <124731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124731#pullrequestreview-671019714
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124731#issuecomment-850218274)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124731]$ echo "nixos.org" | ./results/httpx/bin/httpx -tech-detect

    __    __  __       _  __
   / /_  / /_/ /_____ | |/ /
  / __ \/ __/ __/ __ \|   /
 / / / / /_/ /_/ /_/ /   |
/_/ /_/\__/\__/ .___/_/|_|
             /_/              v1.0.8

                projectdiscovery.io

Use with caution. You are responsible for your actions
Developers assume no liability and are not responsible for any misuse or damage.
https://nixos.org [Asciinema,Netlify]       
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
