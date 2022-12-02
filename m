From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 7.5 -> 7.6, 6.9.2 -> 6.9.3
Date: Fri, 02 Dec 2022 08:06:41 +0000
Message-ID: <202868.c1334884107@nixpkgs.nixlore.dev>
In-Reply-To: <202868@nixpkgs.nixlore.dev>
References: <202868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202868#issuecomment-1334884107
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt Maybe add "check Gradle supports latest OpenJDK" to the release checklist, right after "remove EOL Java versions".

That would imply the "remove EOL Java versions" bullet point exists in the first place.

There is https://github.com/NixOS/nixpkgs/issues/170825 but ideally the openjdk maintainers would take care of all this themselves.
