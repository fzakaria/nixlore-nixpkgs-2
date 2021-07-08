From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Thu, 08 Jul 2021 17:29:00 +0000
Message-ID: <128632.c876616376@nixpkgs.nixlore.dev>
In-Reply-To: <128632@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#issuecomment-876616376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivan-tkatchev  please dont use tags `https://github.com/NixOS/nixpkgs/archive/refs/tags/21.11-pre.tar.gz`.

The tags are mostly meant to allow `git describe` to output correctly.

you should use `nixos-unstable`
