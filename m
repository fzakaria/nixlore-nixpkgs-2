From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-session: Fix 2 minute shutdown delay
Date: Mon, 15 Feb 2021 03:23:35 +0000
Message-ID: <113171.c778913468@nixpkgs.nixlore.dev>
In-Reply-To: <113171@nixpkgs.nixlore.dev>
References: <113171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113171#issuecomment-778913468
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test if it works without https://gitlab.gnome.org/GNOME/gnome-session/-/merge_requests/56? IIRC, we use socket-activated D-Bus.
