From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Wed, 30 Mar 2022 13:16:27 +0000
Message-ID: <153981.c1083128534@nixpkgs.nixlore.dev>
In-Reply-To: <153981@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#issuecomment-1083128534
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks using nixos-rebuild from a darwin host for a linux host that is also used as the build host.
