From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: 8.40 -> 8.41
Date: Thu, 04 Mar 2021 14:54:00 +0000
Message-ID: <115078.r604187817@nixpkgs.nixlore.dev>
In-Reply-To: <115078@nixpkgs.nixlore.dev>
References: <115078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115078#pullrequestreview-604187817
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115078#issuecomment-790673603)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-115078]$ ./results/checkstyle/bin/checkstyle -V
Checkstyle version: 8.41
...ew/pr-115078]$ ./results/checkstyle/bin/checkstyle -h
Usage: checkstyle [-dEghjJtTV] [-b=<xpath>] [-c=<configurationFile>] [-f=<format>]
                  [-o=<outputPath>] [-p=<propertiesFile>] [-s=<suppressionLineColumnNumber>]
[...]
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
