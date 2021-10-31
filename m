From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixosTest:_Fix_infinite_recursion_involving_has?= =?utf-8?q?Context_testScript_whe=E2=80=A6?=
Date: Sun, 31 Oct 2021 17:33:35 +0000
Message-ID: <144014.c955761769@nixpkgs.nixlore.dev>
In-Reply-To: <144014@nixpkgs.nixlore.dev>
References: <144014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144014#issuecomment-955761769
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build nixosTests.nextcloud nixosTests.gitlab

nextcloud: offending evaluation
gitlab: example of a test that uses `useNixStoreImage`
