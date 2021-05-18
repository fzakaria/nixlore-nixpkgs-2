From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: mark julia_10-bin as insecure
Date: Tue, 18 May 2021 10:46:15 +0000
Message-ID: <123463.c843063468@nixpkgs.nixlore.dev>
In-Reply-To: <123463@nixpkgs.nixlore.dev>
References: <123463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123463#issuecomment-843063468
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is that it ships libgit2 and just replacing it with a symlink to a fixed version will break everything?
