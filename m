From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] adobe-reader: add knownVulnerabilities
Date: Tue, 01 Sep 2020 15:02:50 +0000
Message-ID: <96893.c684920615@nixpkgs.nixlore.dev>
In-Reply-To: <96893@nixpkgs.nixlore.dev>
References: <96893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96893#issuecomment-684920615
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably indicate that Adobe is not maintaing the Linux version of the Reader anymore and that this is the last version. Therefore no fixes can be expected.

Or maybe we should say that it will be removed at some future date? (when?) It probably does not make much sense to keep these old, unmaintained proprietary projects. If someone *really* needs it, they could add it to the NUR or make a flake.
