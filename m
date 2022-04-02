From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man: prevent duplication of options
Date: Sat, 02 Apr 2022 15:53:21 +0000
Message-ID: <166509.c1086666866@nixpkgs.nixlore.dev>
In-Reply-To: <166509@nixpkgs.nixlore.dev>
References: <166509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166509#issuecomment-1086666866
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that makes sense, the `xref`s will transclude the target element contents by default.
