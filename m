From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with gnome-keyring after fingerprint auth
Date: Mon, 20 Sep 2021 21:26:42 +0000
Message-ID: <136286.c923327059@nixpkgs.nixlore.dev>
In-Reply-To: <136286@nixpkgs.nixlore.dev>
References: <136286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136286#issuecomment-923327059
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that problem appears only after fingerprint gdm auth via fprintd. Unlock keyring dialog window does not appear after login. Works well with password auth.
