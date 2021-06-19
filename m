From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Sat, 19 Jun 2021 12:21:28 +0000
Message-ID: <127453.c864399234@nixpkgs.nixlore.dev>
In-Reply-To: <127453@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#issuecomment-864399234
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127453` at 304839a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- natron
- ocropus
- rainbowstream

  3 packages failed to build:

- graalvm8 <https://gist.github.com/24f8fbde2f47904deb7e2ea9ac7921f3>
- jvmci8 <https://gist.github.com/e1165e6f134c438729992f3dda44e45f>
- opae <https://gist.github.com/5baf0e8e9446163263e6be90ba610e62>

  12 packages built successfully:

- bitbucket-cli
- buttersink
- cloudmonkey
- datadog-agent
- euca2ools
- fmbt
- git-fast-export
- mercurial_4
- mx
- nixops
- tsung
- zabbix-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
