From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Fri, 30 Jun 2023 21:05:17 +0000
Message-ID: <240780.r1507873633@nixpkgs.nixlore.dev>
In-Reply-To: <240780@nixpkgs.nixlore.dev>
References: <240780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240780#pullrequestreview-1507873633
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @jtojnar. Regarding many of your comments that prospect about improving the module - I really think they are good ideas, but in the meantime the current behavior is not documented so maybe we can postpone them to a later time? Perhaps after this PR, users will read the current state of things and will consider improving the situation via a `nautilus` wrapper and a module, and `dconf` module.
