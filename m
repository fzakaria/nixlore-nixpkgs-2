From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vscode`: fails to start on Mac OS
Date: Mon, 29 May 2023 20:36:11 +0000
Message-ID: <234828.c1567495568@nixpkgs.nixlore.dev>
In-Reply-To: <234828@nixpkgs.nixlore.dev>
References: <234828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234828#issuecomment-1567495568
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have a look into code signing when I have a chance, for reference, if macOS ever complains about launching applications/binaries like your screenshot above:

You can go into System Preferences -> Privacy & Security and if you scroll down there should be a button to click `Open Anyway` which will make macOS remember that binary is okay

https://support.apple.com/en-au/guide/mac-help/mh40616/mac
