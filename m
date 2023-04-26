From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neomutt: 20220429 -> 20230407
Date: Wed, 26 Apr 2023 05:08:44 +0000
Message-ID: <222716.c1522791992@nixpkgs.nixlore.dev>
In-Reply-To: <222716@nixpkgs.nixlore.dev>
References: <222716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222716#issuecomment-1522791992
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 To ensure I test the changes as they are proposed on the PR I use: `nix run github:NixOS/nixpkgs/pull/222716/merge#neomutt -- -F ~/.config/mutt/muttrc`. If I've understood your previous comment correctly that command should avoid a situation like you described. Hope this is helpfulf 🙂
