From: "d4hines" <d4hines@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undocumented: Mailspring requires `gnome-keyring.enable = true;`
Date: Tue, 17 Nov 2020 16:32:29 +0000
Message-ID: <102637.c729046318@nixpkgs.nixlore.dev>
In-Reply-To: <102637@nixpkgs.nixlore.dev>
References: <102637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102637#issuecomment-729046318
X-GitHub-Login: d4hines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a NixOS noob, what are the exact pieces of config you need to get Mailspring to work?

I've tried adding `libgnome-keyring` and `libsecret` and adding `services.gnome3.gnome-keyring.enable = true;` but it doesn't seem to be working.
