From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get Harfbuzz-0.0.gir into gobject-introspection?
Date: Sun, 20 Sep 2020 20:03:16 +0000
Message-ID: <98341.c695829689@nixpkgs.nixlore.dev>
In-Reply-To: <98341@nixpkgs.nixlore.dev>
References: <98341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98341#issuecomment-695829689
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `haskellPackages.gi-harfbuzz` seems to be fetched from binary cache on 2a35f664394b379e0c0785cc769ff6ccc791be39 so it builds on nixos-unstable.
