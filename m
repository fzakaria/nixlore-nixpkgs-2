From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-python: fix configure dependency on python3
Date: Fri, 03 Dec 2021 21:19:13 +0000
Message-ID: <148193.c985834915@nixpkgs.nixlore.dev>
In-Reply-To: <148193@nixpkgs.nixlore.dev>
References: <148193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148193#issuecomment-985834915
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, though note that Python 2 support will be [removed](https://gitlab.freedesktop.org/dbus/dbus-python/-/commit/98cbe2b3ace53ef70738345548402cb4e74a4db7) in the next version.

Will 21.11 be updated with the next (minor) release of dbus-python? If yes, I'd be in favor of not patching this here.
