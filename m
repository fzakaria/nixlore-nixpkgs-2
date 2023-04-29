From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mbrola: split language data
Date: Sat, 29 Apr 2023 08:22:19 +0000
Message-ID: <226869.c1528715807@nixpkgs.nixlore.dev>
In-Reply-To: <226869@nixpkgs.nixlore.dev>
References: <226869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226869#issuecomment-1528715807
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But what would be the workflow for users who want a different language in e.g. okular?

This is a similar problem as dictionary/translation files.

Users should be able to add these impurely to their environment and they should get picked up. And it would be a "nice to have" if there is also a way to purely compose them.
