From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: use config files in /etc/dbus-1/
Date: Fri, 13 May 2022 12:40:25 +0000
Message-ID: <170888.c1126014164@nixpkgs.nixlore.dev>
In-Reply-To: <170888@nixpkgs.nixlore.dev>
References: <170888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170888#issuecomment-1126014164
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest patching the source to look in the place we expect rather than having to fix up every reference to a dbus-broker invocation.

This is what https://github.com/NixOS/nixpkgs/pull/122547 does actually.
