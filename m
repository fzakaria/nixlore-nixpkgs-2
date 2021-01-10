From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enigma: init at 1.21
Date: Sun, 10 Jan 2021 12:48:52 +0000
Message-ID: <108902.c757470945@nixpkgs.nixlore.dev>
In-Reply-To: <108902@nixpkgs.nixlore.dev>
References: <108902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108902#issuecomment-757470945
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, awesome, I didn't realize that development of enigma has picked up again! I'll push a version bump (in a new commit, since I believe there is some value to having the older version available). For the new version, none of the earlier patches are required, but we do need a little bit of CPPFLAGS.

I cannot test on darwin. Let's give the new version a try; if it doesn't work, then I'll mark it as broken.
