From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantheon.elementary-files: 4.5.0 -> 6.0.0
Date: Sat, 17 Jul 2021 10:14:14 +0000
Message-ID: <130368.c881872064@nixpkgs.nixlore.dev>
In-Reply-To: <130368@nixpkgs.nixlore.dev>
References: <130368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130368#issuecomment-881872064
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/files/pull/1512#issuecomment-750410051

Looks like they use https://github.com/elementary/default-settings/pull/204 but later reverted it, opting to use Flatpak for apps https://github.com/elementary/default-settings/pull/215

That will not work for us.
