From: "carosy24" <carosy24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Thu, 27 Jul 2023 00:46:13 +0000
Message-ID: <240509.c1652745892@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1652745892
X-GitHub-Login: carosy24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @Jeffrey-Dozva 

The path is the same as mine, if not try increasing the permissions in the config.yaml.

Also, check the commands before running docker.

docker pull ghcr.io/fluidattacks/makes/arm64:latest
