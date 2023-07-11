From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.semver: 3.0.0 -> 3.0.1
Date: Tue, 11 Jul 2023 05:24:41 +0000
Message-ID: <241855.c1630154695@nixpkgs.nixlore.dev>
In-Reply-To: <241855@nixpkgs.nixlore.dev>
References: <241855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241855#issuecomment-1630154695
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 241855` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.pkutils
- python311Packages.pkutils.dist
- python311Packages.pygogo
- python311Packages.pygogo.dist

  135 packages built:

- appthreat-depscan
- appthreat-depscan.dist
- circup
- circup.dist
- cloudsmith-cli
- cloudsmith-cli.dist
- datadog-agent
- datadog-process-agent
- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- gvm-tools (python310Packages.gvm-tools)
- gvm-tools.dist (python310Packages.gvm-tools.dist)
- home-assistant-component-tests.blebox
- home-assistant-component-tests.plugwise
- home-assistant-component-tests.vilfo
- hwi (python310Packages.hwi)
- hwi.dist (python310Packages.hwi.dist)
- keepkey_agent (python310Packages.keepkey_agent)
- keepkey_agent.dist (python310Packages.keepkey_agent.dist)
- ledger_agent (python310Packages.ledger_agent)
- ledger_agent.dist (python310Packages.ledger_agent.dist)
- localstack (python310Packages.localstack)
- localstack.dist (python310Packages.localstack.dist)
- mozphab
- mozphab.dist
- onlykey-agent
- onlykey-agent.dist
- pentestgpt
- pentestgpt.dist
- pynitrokey
- pynitrokey.dist
- python310Packages.appthreat-vulnerability-db
- python310Packages.appthreat-vulnerability-db.dist
- python310Packages.bitbox02
- python310Packages.bitbox02.dist
- python310Packages.blebox-uniapi
- python310Packages.blebox-uniapi.dist
- python310Packages.glean-sdk
- python310Packages.glean-sdk.dist
- python310Packages.jupyter-repo2docker
- python310Packages.jupyter-repo2docker.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.libagent
- python310Packages.libagent.dist
- python310Packages.milc
- python310Packages.milc.dist
- python310Packages.pkutils
- python310Packages.pkutils.dist
- python310Packages.plugwise
- python310Packages.plugwise.dist
- python310Packages.pontos
- python310Packages.pontos.dist
- python310Packages.pulumi
- python310Packages.pulumi-aws
- python310Packages.pulumi-aws-native
- python310Packages.pulumi-aws-native.dist
- python310Packages.pulumi-aws.dist
- python310Packages.pulumi-azure-native
- python310Packages.pulumi-azure-native.dist
- python310Packages.pulumi-command
- python310Packages.pulumi-command.dist
- python310Packages.pulumi-random
- python310Packages.pulumi-random.dist
- python310Packages.pulumi.dist
- python310Packages.pygogo
- python310Packages.pygogo.dist
- python310Packages.pytenable
- python310Packages.pytenable.dist
- python310Packages.python-gvm
- python310Packages.python-gvm.dist
- python310Packages.semver
- python310Packages.semver.dist
- python310Packages.steamship
- python310Packages.steamship.dist
- trezor_agent (python310Packages.trezor_agent)
- trezor_agent.dist (python310Packages.trezor_agent.dist)
- python310Packages.univers
- python310Packages.univers.dist
- python310Packages.vilfo-api-client
- python310Packages.vilfo-api-client.dist
- python311Packages.appthreat-vulnerability-db
- python311Packages.appthreat-vulnerability-db.dist
- python311Packages.bitbox02
- python311Packages.bitbox02.dist
- python311Packages.blebox-uniapi
- python311Packages.blebox-uniapi.dist
- python311Packages.glean-sdk
- python311Packages.glean-sdk.dist
- python311Packages.gvm-tools
- python311Packages.gvm-tools.dist
- python311Packages.hwi
- python311Packages.hwi.dist
- python311Packages.jupyter-repo2docker
- python311Packages.jupyter-repo2docker.dist
- python311Packages.keepkey_agent
- python311Packages.keepkey_agent.dist
- python311Packages.ledger_agent
- python311Packages.ledger_agent.dist
- python311Packages.libagent
- python311Packages.libagent.dist
- python311Packages.localstack
- python311Packages.localstack.dist
- python311Packages.milc
- python311Packages.milc.dist
- python311Packages.plugwise
- python311Packages.plugwise.dist
- python311Packages.pontos
- python311Packages.pontos.dist
- python311Packages.pulumi
- python311Packages.pulumi-aws
- python311Packages.pulumi-aws.dist
- python311Packages.pulumi.dist
- python311Packages.pytenable
- python311Packages.pytenable.dist
- python311Packages.python-gvm
- python311Packages.python-gvm.dist
- python311Packages.semver
- python311Packages.semver.dist
- python311Packages.steamship
- python311Packages.steamship.dist
- python311Packages.trezor_agent
- python311Packages.trezor_agent.dist
- python311Packages.univers
- python311Packages.univers.dist
- python311Packages.vilfo-api-client
- python311Packages.vilfo-api-client.dist
- qmk
- qmk.dist
- sparrow
- sparrow-unwrapped
- streamlit
- streamlit.dist
- terraform-compliance
- terraform-compliance.dist
