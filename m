From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Mon, 04 Oct 2021 22:58:37 +0000
Message-ID: <138343.c933916918@nixpkgs.nixlore.dev>
In-Reply-To: <138343@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#issuecomment-933916918
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing that pushed me to a single file is that Kotlin and Kotlin-native are release together from the same repo so from my point of view their versions should be kept in sync. (Though, it could be possible to have 3 files, one for the versions and hashes and the other 2 for kotlin and Kotlin-native)
