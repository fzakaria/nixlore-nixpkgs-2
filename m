From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dbus: support dbus-broker
Date: Fri, 12 Feb 2021 19:08:24 +0000
Message-ID: <112879.c778391271@nixpkgs.nixlore.dev>
In-Reply-To: <112879@nixpkgs.nixlore.dev>
References: <112879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112879#issuecomment-778391271
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When testing this I see a lot of `Ignoring duplicate name` messages in the system logs. I assume these were silently ignored by `dbus` and `dbus-broker` is just more verbose about them?

Yep, I believe this is true also.
