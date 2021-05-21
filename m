From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: Fix the database encryption by preloading SQLCipher
Date: Fri, 21 May 2021 09:56:42 +0000
Message-ID: <122926.c845834843@nixpkgs.nixlore.dev>
In-Reply-To: <122926@nixpkgs.nixlore.dev>
References: <122926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122926#issuecomment-845834843
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagisa yeah, they are, feel free to send a PR if you want to improve them.

> However, on systems with no server-side-decorations the tool used (Zenity) appears to not present any question at all, and so the dialog ends up being very vague.

Oh, that's unfortunate. But that's the intended GNOME experience, I guess.
