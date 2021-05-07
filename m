From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rfc3339-validator: fix on darwin
Date: Fri, 07 May 2021 21:51:17 +0000
Message-ID: <122108.c834804844@nixpkgs.nixlore.dev>
In-Reply-To: <122108@nixpkgs.nixlore.dev>
References: <122108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122108#issuecomment-834804844
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122108` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- apache-airflow
- python38Packages.connexion
- python38Packages.flask-appbuilder
- python39Packages.connexion
- python39Packages.flask-appbuilder

  10 packages built:

- python38Packages.apispec
- python38Packages.openapi-schema-validator
- python38Packages.openapi-spec-validator
- python38Packages.prance
- python38Packages.rfc3339-validator
- python39Packages.apispec
- python39Packages.openapi-schema-validator
- python39Packages.openapi-spec-validator
- python39Packages.prance
- python39Packages.rfc3339-validator
