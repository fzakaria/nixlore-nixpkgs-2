From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 17:53:10 +0000
Message-ID: <181723.c1201524508@nixpkgs.nixlore.dev>
In-Reply-To: <181723@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#issuecomment-1201524508
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try getting a monkeypatch working now.

I ended up not having time to do this so.. sorry, but you'll just have to take my word for it. It'd be a mess. The current creating of a git repository, into patching one file should be better. As Winter pointed out, it should result in less breakage in the long run.
