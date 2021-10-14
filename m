From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotwell: 0.31.3 -> 0.30.14
Date: Thu, 14 Oct 2021 15:19:16 +0000
Message-ID: <141605.c943460916@nixpkgs.nixlore.dev>
In-Reply-To: <141605@nixpkgs.nixlore.dev>
References: <141605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141605#issuecomment-943460916
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not related to this PR, I am curious why [versionPolicy](https://github.com/NixOS/nixpkgs/blob/b7451b5d6eca97ae48f55c10702931a0aa035393/pkgs/applications/graphics/shotwell/default.nix#L101) of this is set to `none` and not [`odd-unstable`](https://repology.org/project/shotwell/versions).
