From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: wpa_supplicant: warn on unused config
Date: Tue, 25 Aug 2020 21:31:42 +0000
Message-ID: <96263.c680280273@nixpkgs.nixlore.dev>
In-Reply-To: <96263@nixpkgs.nixlore.dev>
References: <96263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96263#issuecomment-680280273
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume the echo in `script` ends up in one of systemd's logs? (I'm not very well acquainted with systemd)

Yep, and the `<3>` marks it as error priority.
