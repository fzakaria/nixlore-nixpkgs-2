From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 6.1.7 -> 6.1.8
Date: Sat, 29 May 2021 12:19:23 +0000
Message-ID: <124869.r671740817@nixpkgs.nixlore.dev>
In-Reply-To: <124869@nixpkgs.nixlore.dev>
References: <124869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124869#pullrequestreview-671740817
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124869#issuecomment-850822604)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...w/pr-124869]$ ./results/eternal-terminal/bin/et
Eternal Terminal collects crashes and errors in order to help us improve your experience.
The data collected is anonymous.
You can opt-out of telemetry by setting the environment variable ET_NO_TELEMETRY to any non-empty value.

Missing host to connect to

Remote shell for the busy and impatient
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
