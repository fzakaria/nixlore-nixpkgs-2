From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Sun, 27 Dec 2020 05:46:16 +0000
Message-ID: <107405.c751429467@nixpkgs.nixlore.dev>
In-Reply-To: <107405@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#issuecomment-751429467
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pkg-config file is mangled, preventing programs from building https://gitlab.gnome.org/GNOME/gtk/-/issues/3517.
