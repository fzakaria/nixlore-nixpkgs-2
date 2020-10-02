From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildah from fedora - while pulling "fedora" as "localhost/fedora": error obtaining default signature policy: open /etc/containers/policy.json: no such file or directory
Date: Fri, 02 Oct 2020 16:41:40 +0000
Message-ID: <99400.c702837374@nixpkgs.nixlore.dev>
In-Reply-To: <99400@nixpkgs.nixlore.dev>
References: <99400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99400#issuecomment-702837374
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option `virtualisation.containers' defined in `/etc/nixos/configuration.nix' does not exist.

that's a 20.09 option
- a way to use buildah in 20.03?
