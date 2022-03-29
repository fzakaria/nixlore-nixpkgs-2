From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password: 1.12.2 -> 2.0.0
Date: Tue, 29 Mar 2022 00:03:54 +0000
Message-ID: <165321.c1081265992@nixpkgs.nixlore.dev>
In-Reply-To: <165321@nixpkgs.nixlore.dev>
References: <165321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165321#issuecomment-1081265992
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to merging, and I'm very excited for this, but this version of the CLI is not backwards-compatible with v1. How are breaking changes normally handled in `nixpkgs`? Should we create a new package like `_1password_2` to give folks the opportunity to migrate on their own time?
