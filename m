From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-gtk-theme: 2021-06-23 -> 2021-07-27
Date: Tue, 03 Aug 2021 21:33:26 +0000
Message-ID: <131731.c892181068@nixpkgs.nixlore.dev>
In-Reply-To: <131731@nixpkgs.nixlore.dev>
References: <131731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131731#issuecomment-892181068
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is gnome-shell truly needed?

It is a build only dependence.
It is needed because the installation script needs to detect its version.
