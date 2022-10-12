From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.3.1 -> 0.3.2
Date: Wed, 12 Oct 2022 07:49:41 +0000
Message-ID: <195551.c1275738699@nixpkgs.nixlore.dev>
In-Reply-To: <195551@nixpkgs.nixlore.dev>
References: <195551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195551#issuecomment-1275738699
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I hesitated between the two but you are right `wrapProgram` is less likely to break in the future. I'm going to update the PR.
