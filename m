From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 7.1.0 -> 8.0.5
Date: Thu, 29 Jun 2023 07:50:51 +0000
Message-ID: <240485.c1612578575@nixpkgs.nixlore.dev>
In-Reply-To: <240485@nixpkgs.nixlore.dev>
References: <240485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240485#issuecomment-1612578575
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, apparently the library-dependent referrers of graphviz are rare and might be version-pinned anyway (this is a breaking change for some structures)
