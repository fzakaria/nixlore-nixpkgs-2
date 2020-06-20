From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluez has a flaky test
Date: Sat, 20 Jun 2020 05:01:44 +0000
Message-ID: <91011.c646941788@nixpkgs.nixlore.dev>
In-Reply-To: <91011@nixpkgs.nixlore.dev>
References: <91011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91011#issuecomment-646941788
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to help with this: what test fails for you?
 
I consistently get a malloc memory corruption error in test-mesh-crypto, and test-gatt hangs forever...
