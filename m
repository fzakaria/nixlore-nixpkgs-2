From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.clock-override: init at 12
Date: Fri, 15 Jan 2021 01:42:44 +0000
Message-ID: <109363.c760588652@nixpkgs.nixlore.dev>
In-Reply-To: <109363@nixpkgs.nixlore.dev>
References: <109363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109363#issuecomment-760588652
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I mean that one.

If you open Extensions app (`gnome-shell-extension-prefs`) in GNOME, you should see a settings button next to the extension.

It should open and no errors should be logged into system journal (`journalctl -xeaf`).
