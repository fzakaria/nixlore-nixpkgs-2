From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add wayland to library path
Date: Mon, 26 Dec 2022 19:45:40 +0000
Message-ID: <207854.c1365403809@nixpkgs.nixlore.dev>
In-Reply-To: <207854@nixpkgs.nixlore.dev>
References: <207854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207854#issuecomment-1365403809
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only concern would be whether or not this would bring in excess dependencies on X11 systems.
I don't know enough about how the `wayland` package operates to know.
