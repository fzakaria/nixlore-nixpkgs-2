From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-multiple-choice seems broken
Date: Mon, 06 Feb 2023 12:17:03 +0000
Message-ID: <214724.c1418990464@nixpkgs.nixlore.dev>
In-Reply-To: <214724@nixpkgs.nixlore.dev>
References: <214724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214724#issuecomment-1418990464
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I believe that's the root issue, but I'm not sure how to fix this. If it's fully empty besides subdirs, you should just delete it.
