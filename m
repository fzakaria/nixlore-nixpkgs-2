From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Move TODO aliases to aliases.nix
Date: Thu, 08 Apr 2021 11:27:01 +0000
Message-ID: <116335.c815685978@nixpkgs.nixlore.dev>
In-Reply-To: <116335@nixpkgs.nixlore.dev>
References: <116335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116335#issuecomment-815685978
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `iproute` wasn't replaced in all modules, nixpkgs cannot be evaluated without aliases right now.
