From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nar-serve: fix failure
Date: Sun, 28 May 2023 09:06:29 +0000
Message-ID: <179492.c1566022604@nixpkgs.nixlore.dev>
In-Reply-To: <179492@nixpkgs.nixlore.dev>
References: <179492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179492#issuecomment-1566022604
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this pull request because the issue with the Python import has already been addressed in #234116 a few days ago. Additionally, it appears that the problem with the path is an upstream issue, which should be resolved once the merge of https://github.com/numtide/nar-serve/pull/24 is completed.
