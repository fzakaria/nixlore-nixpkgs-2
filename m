From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Whatsapp for linux missing glib-networking
Date: Thu, 10 Jun 2021 22:20:44 +0000
Message-ID: <126485.c859118760@nixpkgs.nixlore.dev>
In-Reply-To: <126485@nixpkgs.nixlore.dev>
References: <126485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126485#issuecomment-859118760
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you tried enabling glib-networking like it asked you? like so `services.gnome.glib-networking.enable = true;`
