From: "WickedSmoke" <WickedSmoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Sun, 01 Oct 2023 17:14:49 +0000
Message-ID: <181866.c1742142933@nixpkgs.nixlore.dev>
In-Reply-To: <181866@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#issuecomment-1742142933
X-GitHub-Login: WickedSmoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the gui.png is missing from render.pak then you need to rebuild that file.  Perhaps the 1.0 version already exists?

Could you try building the 1.3 version first?  I'd like to avoid spending time dealing with outdated ones.
