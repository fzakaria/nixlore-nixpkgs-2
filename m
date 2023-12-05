From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rblake3sum: init at 0.4.0
Date: Tue, 05 Dec 2023 17:07:51 +0000
Message-ID: <259337.c1841248075@nixpkgs.nixlore.dev>
In-Reply-To: <259337@nixpkgs.nixlore.dev>
References: <259337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259337#issuecomment-1841248075
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package seems to have only one binary, rblake3sum; it could be set as meta's mainProgram.

Is this recommended? I always thought that `mainProgram` is useful when there's more than one binary only.
