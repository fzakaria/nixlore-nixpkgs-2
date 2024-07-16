From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Tue, 16 Jul 2024 12:40:57 +0000
Message-ID: <253034.r2180106516@nixpkgs.nixlore.dev>
In-Reply-To: <253034@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#pullrequestreview-2180106516
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, due to the move from `gnome.zenity` to `zenity` (https://github.com/NixOS/nixpkgs/pull/319659) this seems to fail to build on my machine. Also added a nitpick about using `finalAttrs`, but it shouldn't be considered blocking, just nice to have :p
