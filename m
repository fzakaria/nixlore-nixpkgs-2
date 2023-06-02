From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-daemon: 2.3.0 -> 3.0.1
Date: Fri, 02 Jun 2023 23:15:40 +0000
Message-ID: <235669.c1574427188@nixpkgs.nixlore.dev>
In-Reply-To: <235669@nixpkgs.nixlore.dev>
References: <235669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235669#issuecomment-1574427188
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235669` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- python310Packages.apache-airflow
- python310Packages.apache-airflow.dist
- python311Packages.apache-airflow
- python311Packages.apache-airflow.dist

  30 packages failed to build:

- keepkey_agent (python310Packages.keepkey_agent)
- keepkey_agent.dist (python310Packages.keepkey_agent.dist)
- ledger_agent (python310Packages.ledger_agent)
- ledger_agent.dist (python310Packages.ledger_agent.dist)
- pyrosimple
- pyrosimple.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.libagent
- python310Packages.libagent.dist
- python310Packages.salmon-mail
- python310Packages.salmon-mail.dist
- trezor_agent (python310Packages.trezor_agent)
- trezor_agent.dist (python310Packages.trezor_agent.dist)
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.keepkey_agent
- python311Packages.keepkey_agent.dist
- python311Packages.ledger_agent
- python311Packages.ledger_agent.dist
- python311Packages.libagent
- python311Packages.libagent.dist
- python311Packages.salmon-mail
- python311Packages.salmon-mail.dist
- python311Packages.trezor_agent
- python311Packages.trezor_agent.dist

  10 packages built:

- evdevremapkeys
- evdevremapkeys.dist
- luigi
- luigi.dist
- onlykey-agent
- onlykey-agent.dist
- python310Packages.python-daemon
- python310Packages.python-daemon.dist
- python311Packages.python-daemon
- python311Packages.python-daemon.dist
