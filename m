From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okteta, yakuake and pygtk leak dev packages in runtime
Date: Wed, 04 May 2022 06:28:40 +0000
Message-ID: <170486.c1116970853@nixpkgs.nixlore.dev>
In-Reply-To: <170486@nixpkgs.nixlore.dev>
References: <170486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170486#issuecomment-1116970853
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to how Qt works and how Qt is supported/packaged in Nixpkgs. Not ideal, but it's how it is currently.
