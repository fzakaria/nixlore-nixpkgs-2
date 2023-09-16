From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerfile-language-server-nodejs: fix build
Date: Sat, 16 Sep 2023 07:50:33 +0000
Message-ID: <255259.c1722168244@nixpkgs.nixlore.dev>
In-Reply-To: <255259@nixpkgs.nixlore.dev>
References: <255259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255259#issuecomment-1722168244
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, maybe split the commit adding the new maintainer? Quoting CONTRIBUTING.md:
> When adding yourself as maintainer, in the same pull request, make a separate commit with the message maintainers: add `<handle>`. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/maintainers/README.md) for details.

---

Result of `nixpkgs-review pr 255259` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dockerfile-language-server-nodejs
