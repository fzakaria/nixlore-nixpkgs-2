From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-client-glib-usb-helper: Error setting facl: Operation not permitted
Date: Sun, 03 Jan 2021 10:36:08 +0000
Message-ID: <103981.c753597167@nixpkgs.nixlore.dev>
In-Reply-To: <103981@nixpkgs.nixlore.dev>
References: <103981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103981#issuecomment-753597167
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue. The aforementioned `setuid` workaround did work as well.
