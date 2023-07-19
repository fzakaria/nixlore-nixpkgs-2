From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 14:30:42 +0000
Message-ID: <244358.c1642201523@nixpkgs.nixlore.dev>
In-Reply-To: <244358@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#issuecomment-1642201523
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know I like parts, but I was kind of expecting this to do the splitting between `/` thing.
I'd frame this as making the path relative or splitting it from its root.
`lib.path.splitRoot`?
