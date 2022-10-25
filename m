From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.nautilus: use the gtk4 FileChooser settings schema (fixes crash-on-start)
Date: Tue, 25 Oct 2022 16:21:35 +0000
Message-ID: <195985.c1290825758@nixpkgs.nixlore.dev>
In-Reply-To: <195985@nixpkgs.nixlore.dev>
References: <195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195985#issuecomment-1290825758
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I understand this may be a Nautilus bug, but it is nearly unusable for me, so I had to revert to the GTK3 version. Leaving this here in case someone else experiences the same issue: https://github.com/gvolpe/nix-config/commit/397c9a8566f8232b0675f00702439fa75a695bf2
