From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blast-bin: init at 2.13.0
Date: Sun, 02 Apr 2023 14:57:32 +0000
Message-ID: <224345.c1493365128@nixpkgs.nixlore.dev>
In-Reply-To: <224345@nixpkgs.nixlore.dev>
References: <224345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224345#issuecomment-1493365128
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we have a seperate blast-bin derivation, lets at least
a ) signal that it is darwin-only and other users should use `blast` for the linux ver or
b ) provide it for linux also (would it be hard?)
