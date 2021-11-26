From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.keymap.qwertz fails on aarch64-linux
Date: Fri, 26 Nov 2021 11:01:47 +0000
Message-ID: <147294.c979883594@nixpkgs.nixlore.dev>
In-Reply-To: <147294@nixpkgs.nixlore.dev>
References: <147294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147294#issuecomment-979883594
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we could remove `keymap.qwertz.aarch64-linux` from the blocking set, at least for now.  It certainly doesn't feel so critical to me.  (Though qwertz layout gets vast majority in my country actually.)
