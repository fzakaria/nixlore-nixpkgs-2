From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Sun, 06 Feb 2022 15:54:37 +0000
Message-ID: <145824.c1030860333@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-1030860333
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been fixed for both [gvfs](https://github.com/NixOS/nixpkgs/pull/153501) (GNOME & co.) and [Plasma](https://github.com/NixOS/nixpkgs/pull/155405) and relevant PRs backported to 21.11.
