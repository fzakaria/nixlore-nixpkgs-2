From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] [20.03] Gnome 3.34 updates (the sequel)
Date: Thu, 16 Jul 2020 20:26:36 +0000
Message-ID: <93114.r450190591@nixpkgs.nixlore.dev>
In-Reply-To: <93114@nixpkgs.nixlore.dev>
References: <93114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93114#pullrequestreview-450190591
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at the commits I would expect this to be fine, but I have already garbage collected the previous cycle from my mind. I would be wary of GTK update but the changelog looks okay except for Wayland bump (not an issue) and graphical changes (might break layout of some apps). GLib and GOM changes look okay too.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
