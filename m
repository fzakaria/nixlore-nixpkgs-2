From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semver: exclude documentation from tests
Date: Wed, 12 Jan 2022 11:14:48 +0000
Message-ID: <154745.c1010930783@nixpkgs.nixlore.dev>
In-Reply-To: <154745@nixpkgs.nixlore.dev>
References: <154745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154745#issuecomment-1010930783
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 154745` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- apache-airflow (python39Packages.apache-airflow)
- home-assistant
- python310Packages.apache-airflow
- python310Packages.flask-appbuilder
- python310Packages.hwi
- python310Packages.keepkey_agent
- python310Packages.ledger_agent
- python310Packages.libagent
- python310Packages.trezor_agent

  37 packages built:

- azure-cli
- cloudsmith-cli
- hwi (python39Packages.hwi)
- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- onlykey-agent
- python310Packages.apispec
- python310Packages.bitbox02
- python310Packages.blebox-uniapi
- python310Packages.jupyter-repo2docker
- python310Packages.milc
- python310Packages.pkutils
- python310Packages.plugwise
- python310Packages.prance
- python310Packages.pygogo
- python310Packages.pytenable
- python310Packages.semver
- python310Packages.vilfo-api-client
- python39Packages.apispec
- python39Packages.bitbox02
- python39Packages.blebox-uniapi
- python39Packages.flask-appbuilder
- python39Packages.jupyter-repo2docker
- python39Packages.libagent
- python39Packages.milc
- python39Packages.pkutils
- python39Packages.plugwise
- python39Packages.prance
- python39Packages.pygogo
- python39Packages.pytenable
- python39Packages.semver
- trezor_agent (python39Packages.trezor_agent)
- python39Packages.vilfo-api-client
- qmk
- sublime-music
- terraform-compliance
- tribler
