From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: prepare for meson 0.61
Date: Sat, 15 Jan 2022 05:06:17 +0000
Message-ID: <154979.c1013613528@nixpkgs.nixlore.dev>
In-Reply-To: <154979@nixpkgs.nixlore.dev>
References: <154979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154979#issuecomment-1013613528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message should not contain a branch tag since it will end up in all branches in the end. Also it prevents ofborg from determining a package to build (it uses the text before colon).
