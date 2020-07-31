From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] the-way: 0.4.0 -> 0.6.1
Date: Fri, 31 Jul 2020 15:04:13 +0000
Message-ID: <94328.c667167582@nixpkgs.nixlore.dev>
In-Reply-To: <94328@nixpkgs.nixlore.dev>
References: <94328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94328#issuecomment-667167582
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any commands that does something witht he FS ends up with this error: `Unsupported: cannot change the io buffer size across restarts. please change it back to 8388608`.

I'll have to check if that's something related to upstream or this.
