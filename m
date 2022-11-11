From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Fri, 11 Nov 2022 18:42:51 +0000
Message-ID: <193783.c1312063041@nixpkgs.nixlore.dev>
In-Reply-To: <193783@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#issuecomment-1312063041
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes sense. Like you mentioned, this is the client and the error was related to the database. I haven't had a case where the CPU model needs to be considered, so I can't provide more input unfortunately.

Ok. In that case I'll disable tests but keep the test code around for the next time I need to upgrade.
