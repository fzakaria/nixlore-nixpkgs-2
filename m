From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitlab-runner: systemd-networkd tries to manage network links
Date: Sat, 08 Jul 2023 20:23:42 +0000
Message-ID: <242062.c1627482613@nixpkgs.nixlore.dev>
In-Reply-To: <242062@nixpkgs.nixlore.dev>
References: <242062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242062#issuecomment-1627482613
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo I assume you are using the docker executor.

I would assume this warning is also produced when you start a container from the docker cli.

Could you verify this.
