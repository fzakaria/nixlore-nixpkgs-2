From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/jenkins: Introduce declarative credentials management
Date: Fri, 15 Jul 2022 11:55:07 +0000
Message-ID: <121958.c1185471906@nixpkgs.nixlore.dev>
In-Reply-To: <121958@nixpkgs.nixlore.dev>
References: <121958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121958#issuecomment-1185471906
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, indeed, as the description of the PR says:

> It relies on the [plugins.jenkins.io/credentials](https://plugins.jenkins.io/credentials/) plugin to be installed, but as [jenkinsPlugins2nix](https://search.nixos.org/packages?channel=20.09&show=haskellPackages.jenkinsPlugins2nix&from=0&size=50&sort=relevance&query=jenkinsPlugins2nix) is broken, I did not know how to add it to the configuration...
