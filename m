From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Couldn't open links in vscode/ium-fhs with Brave Browser in KDE Plasma.
Date: Sun, 01 Oct 2023 21:18:54 +0000
Message-ID: <258464.c1742205110@nixpkgs.nixlore.dev>
In-Reply-To: <258464@nixpkgs.nixlore.dev>
References: <258464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258464#issuecomment-1742205110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirm box:

I don't know the language in the screenshot and can't tell you what the actual problem is but it is surely not that chmod +x is missing on the desktop file. I checked some desktop files on my system and they all didn't have it.

> * Try to open link with VSCodium
> 
> * Confirm box will popup
> 
> * After confirmation nothing happens


Are you using vscodium-fhs? Can you reproduce this with ``xdg-open https://example.com``?
