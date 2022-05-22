From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help with building qtbase for aarch64-darwin
Date: Sun, 22 May 2022 16:46:47 +0000
Message-ID: <174008.c1133933048@nixpkgs.nixlore.dev>
In-Reply-To: <174008@nixpkgs.nixlore.dev>
References: <174008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174008#issuecomment-1133933048
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has the Apple SDK been updated to the latest version? You definitely need the latest version to compile Qt 5.15 on Darwin, on any architecture.
