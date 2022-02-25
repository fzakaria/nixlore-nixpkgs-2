From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron had been broken recently on 21.11-beta
Date: Fri, 25 Feb 2022 14:13:42 +0000
Message-ID: <147319.c1050887822@nixpkgs.nixlore.dev>
In-Reply-To: <147319@nixpkgs.nixlore.dev>
References: <147319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147319#issuecomment-1050887822
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same behaviour as @pshirshov; the `libsecret` error if I run todoist by hand with `.electron-wrapped`, and the `chrome_crashpad_handler` error if I just run `todoist-electron` directly.
