From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: granted: init at 0.4.0
Date: Mon, 14 Aug 2023 09:41:42 +0000
Message-ID: <198995.c1677010551@nixpkgs.nixlore.dev>
In-Reply-To: <198995@nixpkgs.nixlore.dev>
References: <198995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198995#issuecomment-1677010551
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinjlowm though take note, that granted nix pkg might be broken as of now, they have updated the code, probably their shell scripts as well, and references between them. I could have guaranteed package when I packaged it, but it's not stable as of now. I'm using `aws-sso` currently.
