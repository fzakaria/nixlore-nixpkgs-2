From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs manual: python section: comments on missing tkinter section
Date: Tue, 04 Jun 2024 03:42:20 +0000
Message-ID: <251961.c2146527853@nixpkgs.nixlore.dev>
In-Reply-To: <251961@nixpkgs.nixlore.dev>
References: <251961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251961#issuecomment-2146527853
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to wrap the relevant commands so print Nix-specific instructions to stderr when running Python commands which require tkinter? That way users won't have to know about this limitation or this section of the documentation in advance.
