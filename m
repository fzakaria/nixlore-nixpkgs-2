From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Sat, 12 Dec 2020 17:27:39 +0000
Message-ID: <106759.c743787678@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-743787678
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/mesonbuild/meson/issues/7453 for the lack of upstream functionality which is why we keep on hitting this issue with packages using Meson.
