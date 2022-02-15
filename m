From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 11:31:44 +0000
Message-ID: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

I apologize for the dreaded title type, but nothing else describes the problem I have.

I follow the `master` branch of `nixpkgs` with my system flake configuration. Yesterday, I decided to install KMail. I entered `kmail` in my list  of system applications and rebuilt the system. The application itself works ... except for the Akonadi program. Which means KMail is useless.

I then proceeded to search the internet for anything that could make Akonadi start properly and nothing worked. Even more suspiciously, there are no recent reports of broken Akonadi on NixOS. The most significant potential problem with my configuration would be its purity as it is built from a flake.

### Path Forward

I am not able to think of anything, that I could immediately post as supporting information. How can I even begin to help explore this problem? I am completely in the dark when it comes to KDE troubleshooting.

### Maintainers

@ttuegel @vandenoever @nyanloutre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160145
