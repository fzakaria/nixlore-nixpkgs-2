From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Fri, 13 May 2022 21:04:39 +0000
Message-ID: <122547.c1126509080@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1126509080
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're right, it should be added to dunst's dependencies. my intention was to bring awareness to the fact that this is a breaking change in behavior between `services.dbus` and `services.dbus-broker`.
