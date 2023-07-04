From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Tue, 04 Jul 2023 23:13:35 +0000
Message-ID: <241537.c1620821142@nixpkgs.nixlore.dev>
In-Reply-To: <241537@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#issuecomment-1620821142
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved a issue about the icons, found out that pypi dont ship the icons but github yes. This broke the update script, that is now fixed.
