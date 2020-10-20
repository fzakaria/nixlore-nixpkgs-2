From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dlang toolchain update
Date: Tue, 20 Oct 2020 12:14:18 +0000
Message-ID: <99392.c712806423@nixpkgs.nixlore.dev>
In-Reply-To: <99392@nixpkgs.nixlore.dev>
References: <99392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99392#issuecomment-712806423
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tilix is a terminal emulator that is written in D, that's why. I'm investigating, it seems that it's failing to link to a few Druntime library template instances.

But I don't have a Mac so investigating the Darwin problem is easier said than done. I have no experience about Darling, does it pay to try to troubleshoot Darwin builds with it?
