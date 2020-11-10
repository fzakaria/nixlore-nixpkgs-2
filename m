From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gst-plugins-bad does not build on Darwin
Date: Tue, 10 Nov 2020 19:02:05 +0000
Message-ID: <103274.c724901214@nixpkgs.nixlore.dev>
In-Reply-To: <103274@nixpkgs.nixlore.dev>
References: <103274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103274#issuecomment-724901214
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, could you try on 0da76dab4c2 like OP does. Fixing git will need to be done separately, possibly by disabling docs on Darwin.
