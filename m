From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule might produce different checksum depending on the platform (linux <> darwin)
Date: Sat, 10 Jul 2021 23:02:55 +0000
Message-ID: <129730.c877714778@nixpkgs.nixlore.dev>
In-Reply-To: <129730@nixpkgs.nixlore.dev>
References: <129730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129730#issuecomment-877714778
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a case-insensitive conflict with `github.com/Microsoft` and `github.com/microsoft`.
