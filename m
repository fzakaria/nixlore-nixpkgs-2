From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Tue, 14 Jun 2022 12:18:57 +0000
Message-ID: <174634.c1155107900@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#issuecomment-1155107900
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding `sqliteman`, it can be removed _IMHO_. There are alternatives like `sqlitebrowser` in nixpkgs.

Agreed, this is what other systems like OpenBSD have done as well:
https://github.com/openbsd/ports/blob/c524e3289150b021496ee47f6027b13850b3ab8d/devel/quirks/files/reference#L6
