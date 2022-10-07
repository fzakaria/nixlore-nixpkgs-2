From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notify: 1.0.2 -> 1.0.4
Date: Fri, 07 Oct 2022 11:05:07 +0000
Message-ID: <194813.r1134303049@nixpkgs.nixlore.dev>
In-Reply-To: <194813@nixpkgs.nixlore.dev>
References: <194813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194813#pullrequestreview-1134303049
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/194813#issuecomment-1271447001)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-194813]$ ./results/notify/bin/notify 

             __  _ ___    
  ___  ___  / /_(_) _/_ __
 / _ \/ _ \/ __/ / _/ // /
/_//_/\___/\__/_/_/ \_, / v1.0.4
                   /___/  

		projectdiscovery.io

Use with caution. You are responsible for your actions
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
