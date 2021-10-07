From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unnecessary Cargo.lock patches
Date: Thu, 07 Oct 2021 18:36:12 +0000
Message-ID: <140864.c938053541@nixpkgs.nixlore.dev>
In-Reply-To: <140864@nixpkgs.nixlore.dev>
References: <140864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140864#issuecomment-938053541
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the patches a required, either they are not on crates.io or the crates.io also doesn't have a `Cargo.lock`
Some are harder to migrate, which I might address in the sequel
