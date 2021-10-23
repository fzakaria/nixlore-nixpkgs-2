From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Sat, 23 Oct 2021 17:59:48 +0000
Message-ID: <137649.c950189730@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-950189730
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jmc-figueira Thanks! Do you use any environment variables such as `MOZ_DBUS_REMOTE=1`?

I actually didn't use that, but maybe I should. `MOZ_ENABLE_WAYLAND=1` is set by using the `firefox-wayland` package.
