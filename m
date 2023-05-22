From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gi-gtk-declarative
Date: Mon, 22 May 2023 07:18:50 +0000
Message-ID: <233158.c1556673353@nixpkgs.nixlore.dev>
In-Reply-To: <233158@nixpkgs.nixlore.dev>
References: <233158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233158#issuecomment-1556673353
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. Considering how there hasn't been much effort on trying to fix it, and how there hasn't been a commit for about 2 years, should we just patch in https://github.com/owickstrom/gi-gtk-declarative/pull/108? (note, it's a different MR from the one you listed--it seems this one is more up to date)
