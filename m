From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: Change default CMake flags for package
Date: Sat, 04 Jul 2020 22:37:03 +0000
Message-ID: <92291.c653819551@nixpkgs.nixlore.dev>
In-Reply-To: <92291@nixpkgs.nixlore.dev>
References: <92291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92291#issuecomment-653819551
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just always enable them? Unless they experimental or blow up the package size too much, I would just always include them.
