From: "johanno" <johanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windscribe
Date: Sun, 09 Jun 2024 21:33:01 +0000
Message-ID: <158368.c2156799338@nixpkgs.nixlore.dev>
In-Reply-To: <158368@nixpkgs.nixlore.dev>
References: <158368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2156799338
X-GitHub-Login: johanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it here:
https://github.com/NixOS/nixpkgs/compare/master...johanno:nixpkgs:windscribe_pkg

Both compile from source and use the deb file.
The compile from source ended in some weird c error I didn't understand and the deb file attempt opens the UI loader but then just hangs without any indication whats not working.
