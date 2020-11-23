From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: 0.8.1 -> 0.8.2
Date: Mon, 23 Nov 2020 08:45:57 +0000
Message-ID: <104494.c732016106@nixpkgs.nixlore.dev>
In-Reply-To: <104494@nixpkgs.nixlore.dev>
References: <104494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104494#issuecomment-732016106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `chroma --version` outputs only `?-?-?`, but otherwise seems to work fine

This should fixed. You probably need to pass in the version at build time.
