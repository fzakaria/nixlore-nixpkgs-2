From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet doesn't unlock on SDDM
Date: Sat, 13 Jul 2024 17:58:43 +0000
Message-ID: <258296.c2227028192@nixpkgs.nixlore.dev>
In-Reply-To: <258296@nixpkgs.nixlore.dev>
References: <258296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258296#issuecomment-2227028192
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just the starting pr, that changed pam system needs to be adapted in the sddms module. That is not yet done.


Tho I don't see the issue on my end, I can unlock kwallet with my sddms login.
