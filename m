From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dendrite 0.13.1 - level=panic msg="failed to connect to room server db" error="unable to insert executed migrations: unable to prepare insert statement: database is locked"
Date: Sat, 15 Jul 2023 11:48:27 +0000
Message-ID: <243621.c1636744691@nixpkgs.nixlore.dev>
In-Reply-To: <243621@nixpkgs.nixlore.dev>
References: <243621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243621#issuecomment-1636744691
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sanderhollaar I've proposed PR #243634 to address this issue.
Let me know if the issue still occurs after applying the commit.
