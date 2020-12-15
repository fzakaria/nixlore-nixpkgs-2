From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchMavenArtifact: switch mirrors to https
Date: Tue, 15 Dec 2020 20:40:58 +0000
Message-ID: <106650.c745554227@nixpkgs.nixlore.dev>
In-Reply-To: <106650@nixpkgs.nixlore.dev>
References: <106650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106650#issuecomment-745554227
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem @terlar.
I've messed up fixed output derivations by "testing" them only to find out later that they didn't run because the output was still in the store.
