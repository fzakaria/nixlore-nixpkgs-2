From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs podman and qemu on darwin don't play well together
Date: Wed, 20 Mar 2024 21:59:30 +0000
Message-ID: <169118.c2010717976@nixpkgs.nixlore.dev>
In-Reply-To: <169118@nixpkgs.nixlore.dev>
References: <169118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169118#issuecomment-2010717976
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I retract my previous claim that this ticket should be closed.  I don't know why one of my machines was spared this issue.  Another machine using a more recent `podman` at 4.9.3 ran into this issue and required the manual fix listed above.
