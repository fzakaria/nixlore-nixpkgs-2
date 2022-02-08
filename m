From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Tue, 08 Feb 2022 21:15:14 +0000
Message-ID: <158034.r876643089@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#pullrequestreview-876643089
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did the enable option go away? it would be very good to have one for  this module, scowl would add over 100MB to our system closure size for no tangible benefit to us.

indentation of stuff in the top-level let is also a bit wonky, usually let bindings are indented by two spaces. but all in all this is shaping up nicely :)
