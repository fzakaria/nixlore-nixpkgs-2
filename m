From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo115Module: Remove
Date: Sat, 29 Jan 2022 21:53:47 +0000
Message-ID: <157317.c1024993556@nixpkgs.nixlore.dev>
In-Reply-To: <157317@nixpkgs.nixlore.dev>
References: <157317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157317#issuecomment-1024993556
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh - I didn't realize there were packages which used go 1.15 directly. coyim is a mess (doesn't build with 0.16, 0.17, and the new prerelease is also unbuildable), so i wasn't going to touch it. Let me poke the others.
