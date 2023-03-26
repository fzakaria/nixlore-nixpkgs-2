From: "heinwol" <heinwol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq fails to open external links
Date: Sun, 26 Mar 2023 18:52:35 +0000
Message-ID: <218471.c1484185795@nixpkgs.nixlore.dev>
In-Reply-To: <218471@nixpkgs.nixlore.dev>
References: <218471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218471#issuecomment-1484185795
X-GitHub-Login: heinwol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Expected behavior
> 
> The line `new-window https://chrismcveigh.com/cm/welcome.html` is printed in the terminal where logseq is running from, but the URL is not opened on Firefox.

I confirm the issue is still there, although I'm on kde xorg. Maybe irrelevant, but the behavior is exactly the same.
```
 - host os: `Linux 5.15.104, NixOS, 23.05 (Stoat), 23.05pre467130.a64e169e396`
```
