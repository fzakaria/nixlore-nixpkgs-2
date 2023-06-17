From: "NL-TCH" <NL-TCH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Sat, 17 Jun 2023 11:15:26 +0000
Message-ID: <135789.c1595711561@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#issuecomment-1595711561
X-GitHub-Login: NL-TCH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cool thanks, 2 things:
1. when installing the .deb you have to agree to the license, i would advise you inform the user of the licence you accepted on their behalf.
2. the packettracer8 works only on wayland, on x11 you get a backend error (maybe inform the user about that also)

by informing i mean in the https://search.nixos.org/packages page or anywhere else.

thanks for answering btw!
