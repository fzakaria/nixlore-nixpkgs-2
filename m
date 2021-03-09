From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 3.1.1 -> 3.2.0
Date: Tue, 09 Mar 2021 16:30:23 +0000
Message-ID: <115548.r607612063@nixpkgs.nixlore.dev>
In-Reply-To: <115548@nixpkgs.nixlore.dev>
References: <115548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115548#pullrequestreview-607612063
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115548#issuecomment-794123381)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-115548]$ ./results/sabnzbd/bin/sabnzbd -h

Usage: SABnzbd.py [-f <configfile>] <other options>

Options marked [*] are stored in the config file

Options:
  -f  --config-file <ini>  Location of config file
[...]
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
