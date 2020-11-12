From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty tests fail on Darwin
Date: Thu, 12 Nov 2020 22:33:02 +0000
Message-ID: <103638.c726382565@nixpkgs.nixlore.dev>
In-Reply-To: <103638@nixpkgs.nixlore.dev>
References: <103638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103638#issuecomment-726382565
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by reboot.  Logging out was not sufficient.  Will see if installing JuliaMono causes that test to fail and report upstream if so.
