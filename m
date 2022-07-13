From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscad fails to open a file on wayland
Date: Wed, 13 Jul 2022 03:37:12 +0000
Message-ID: <181310.c1182728178@nixpkgs.nixlore.dev>
In-Reply-To: <181310@nixpkgs.nixlore.dev>
References: <181310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181310#issuecomment-1182728178
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging by the error message, this might be as simple as compiling with wayland in the deps like https://github.com/NixOS/nixpkgs/pull/171991 ?
