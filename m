From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.13p3 -> 1.9.14p3
Date: Thu, 27 Jul 2023 02:09:11 +0000
Message-ID: <240681.c1652808853@nixpkgs.nixlore.dev>
In-Reply-To: <240681@nixpkgs.nixlore.dev>
References: <240681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240681#issuecomment-1652808853
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream bug was fixed. Cherry-picked the patch since there's no immediate plans to include it in a patch release (it's a minor bug that's unlikely to have impacted much other than us), this should be ready to review/merge when ofborg is happy.
