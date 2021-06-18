From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: init at 2021-06-16
Date: Fri, 18 Jun 2021 21:11:16 +0000
Message-ID: <119564.c864276047@nixpkgs.nixlore.dev>
In-Reply-To: <119564@nixpkgs.nixlore.dev>
References: <119564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119564#issuecomment-864276047
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz thanks for the note, i'll consider backporting `c2ffi` and the `unstable-updater` change to the 21.05 release, but first i'd like to see this working here.

i have added back the `unstableGitUpdater` to this PR.

note that i don't know how to test the updater part, it's merely a best effort attempt from me.
