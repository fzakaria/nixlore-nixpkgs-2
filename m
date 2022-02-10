From: "Gcenx" <Gcenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Thu, 10 Feb 2022 19:19:05 +0000
Message-ID: <158534.c1035374967@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1035374967
X-GitHub-Login: Gcenx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant rather that it would be nice if moltenvk could be built against the tagged SDK versions of everything. 

That’s already the case for a MoltenVK release. But those aren’t always the latest release.

Why not just go the same route as brew?, the dependencies are only required at build-time.
