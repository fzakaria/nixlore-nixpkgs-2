From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pamela: enable tests
Date: Thu, 03 Feb 2022 22:30:13 +0000
Message-ID: <158056.c1029462010@nixpkgs.nixlore.dev>
In-Reply-To: <158056@nixpkgs.nixlore.dev>
References: <158056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158056#issuecomment-1029462010
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158056` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python310Packages.batchspawner
- python310Packages.dockerspawner
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.oauthenticator

  9 packages built:

- python310Packages.pamela
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- python39Packages.pamela
