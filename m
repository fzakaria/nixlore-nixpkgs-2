From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 21.1.1 -> 21.1.2
Date: Wed, 28 Jun 2023 12:34:57 +0000
Message-ID: <240297.c1611321349@nixpkgs.nixlore.dev>
In-Reply-To: <240297@nixpkgs.nixlore.dev>
References: <240297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240297#issuecomment-1611321349
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce the failure locally, let's try again.
@ofborg test keycloak.mariadb keycloak.mysql keycloak.postgres
