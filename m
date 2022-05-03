From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: include config in package
Date: Tue, 03 May 2022 20:11:56 +0000
Message-ID: <171422.c1116544604@nixpkgs.nixlore.dev>
In-Reply-To: <171422@nixpkgs.nixlore.dev>
References: <171422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171422#issuecomment-1116544604
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought if we should use the calamares package as our installer, but maybe someone want to make their own distro based on NixOS and Calamares. So it makes sense to separate it.

Maybe you can add a very simple example.conf and add it to `share`?
