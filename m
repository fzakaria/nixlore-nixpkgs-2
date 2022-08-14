From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.eog: 42.2 -> 42.3
Date: Sun, 14 Aug 2022 14:40:44 +0000
Message-ID: <186524.c1214392137@nixpkgs.nixlore.dev>
In-Reply-To: <186524@nixpkgs.nixlore.dev>
References: <186524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186524#issuecomment-1214392137
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/eog/-/blob/047bce9983fc0d5f0dbfdc6ab7f4fab86d6f0221/src/eog-error-message-area.c#L37 is a header not supported on Darwin, likely not a new failure.
