From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: don't depend on build python
Date: Fri, 06 Oct 2023 06:29:39 +0000
Message-ID: <259109.c1750052194@nixpkgs.nixlore.dev>
In-Reply-To: <259109@nixpkgs.nixlore.dev>
References: <259109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259109#issuecomment-1750052194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh `patchShebangs --host` can put in _build_ python?

EDIT: I didn't know the flag and don't really know cross stuff well, but it certainly looks surprising at a glance.
