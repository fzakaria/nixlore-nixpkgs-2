From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to get EGL working with Intel integrated graphics
Date: Fri, 30 Sep 2022 17:59:48 +0000
Message-ID: <169792.c1263862285@nixpkgs.nixlore.dev>
In-Reply-To: <169792@nixpkgs.nixlore.dev>
References: <169792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169792#issuecomment-1263862285
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PAI5REECHO 
For me the issue is resolved.
The problem was, that I pinned the looking-glass-client package to a different nixpkgs branch than the rest of the system.
