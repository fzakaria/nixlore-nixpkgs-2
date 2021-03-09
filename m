From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safety-cli: 1.9.0 -> 1.10.3
Date: Tue, 09 Mar 2021 16:18:56 +0000
Message-ID: <115540.r607598650@nixpkgs.nixlore.dev>
In-Reply-To: <115540@nixpkgs.nixlore.dev>
References: <115540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115540#pullrequestreview-607598650
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
...ew/pr-115540]$ ./results/safety-cli/bin/safety --help
Usage: safety [OPTIONS] COMMAND [ARGS]...

Options:
  --version  Show the version and exit.
  --help     Show this message and exit.

Commands:
  check
  license
  review

...ew/pr-115540]$ ./results/safety-cli/bin/safety --version
safety, version 1.10.3
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
