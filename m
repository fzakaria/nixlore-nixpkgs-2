From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.evince: add flag for the nautilus extension
Date: Mon, 17 Oct 2022 18:46:56 +0000
Message-ID: <166732.c1281321908@nixpkgs.nixlore.dev>
In-Reply-To: <166732@nixpkgs.nixlore.dev>
References: <166732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166732#issuecomment-1281321908
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... the extension does not support Nautilus 43.

[Upstream developer's message](https://gitlab.gnome.org/GNOME/evince/-/issues/1822#note_1503974) suggests that this might be temporary. While I don't think merging this would be problematic, I don't see much value in doing so either since Nautilus version is already 43 on master. We can continue if the current situation changes.
