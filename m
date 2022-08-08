From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit: init at 3.2.0
Date: Mon, 08 Aug 2022 17:45:28 +0000
Message-ID: <172568.c1208421647@nixpkgs.nixlore.dev>
In-Reply-To: <172568@nixpkgs.nixlore.dev>
References: <172568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172568#issuecomment-1208421647
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit as a package sounds okay to me. Looking at [other distros](https://repology.org/project/commit/versions), only AUR appears to ship it and they use the name as well.

So I would say `linux_testing_bcachefs` needs to be fixed.

cc @Madouura who last touched `linux_testing_bcachefs` in https://github.com/NixOS/nixpkgs/pull/171347
