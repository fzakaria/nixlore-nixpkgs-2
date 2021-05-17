From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `nixos-rebuild` to `nixos`
Date: Mon, 17 May 2021 09:12:08 +0000
Message-ID: <122715.c842160740@nixpkgs.nixlore.dev>
In-Reply-To: <122715@nixpkgs.nixlore.dev>
References: <122715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122715#issuecomment-842160740
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree, but how does renaming prevent that?

Because it is much easier to push breaking changes in the new WIP tool (like changing command names, structure, behaviour, etc.), while still keeping the old one - it would be a missed opportunity to not take advantage of this, nothing more.
After thinking about it i don't think that it is as critical in this case, but still.
