From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] plasma5: printer dialog not working
Date: Sun, 18 Oct 2020 19:01:04 +0000
Message-ID: <98536.c711382125@nixpkgs.nixlore.dev>
In-Reply-To: <98536@nixpkgs.nixlore.dev>
References: <98536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98536#issuecomment-711382125
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to define what works:

- [X] Cups, configuring printers through cups, and shows as an option when doing the smart search
- [X] Applications > Print , works fine
- [ ] Print widget located on the system tray. (Shows qml import error from first post)

EDIT:
I tried the calculator, resource monitors, and around 10 other widgets, and they all work fine. Just the print widget seems to be having issues.
