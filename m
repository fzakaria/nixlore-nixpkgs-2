From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome SIGTRAP when a window is moved in the activities view
Date: Sun, 28 May 2023 09:19:54 +0000
Message-ID: <234408.c1566030592@nixpkgs.nixlore.dev>
In-Reply-To: <234408@nixpkgs.nixlore.dev>
References: <234408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234408#issuecomment-1566030592
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a fix/workaround: disabling the home-manager gtk module
