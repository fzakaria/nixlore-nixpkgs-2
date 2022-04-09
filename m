From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: systemd service hardening
Date: Sat, 09 Apr 2022 20:54:20 +0000
Message-ID: <163030.c1094122826@nixpkgs.nixlore.dev>
In-Reply-To: <163030@nixpkgs.nixlore.dev>
References: <163030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163030#issuecomment-1094122826
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify - do you mean:

* running the github actions runner inside of docker using systemd and this module
* running the github actions runner on NixOS and running a CI job with docker
