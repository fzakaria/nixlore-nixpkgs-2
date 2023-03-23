From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/trivial: add `on`
Date: Thu, 23 Mar 2023 19:16:44 +0000
Message-ID: <219742.c1481760994@nixpkgs.nixlore.dev>
In-Reply-To: <219742@nixpkgs.nixlore.dev>
References: <219742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219742#issuecomment-1481760994
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm gotta say, I'm not convinced we need this. It only allows avoiding a single duplication of an identifier, but it's in turn much harder to read.
