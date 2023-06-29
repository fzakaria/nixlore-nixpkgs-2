From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix build failure caused by duplicate dependency in Cargo.toml
Date: Thu, 29 Jun 2023 16:14:38 +0000
Message-ID: <178714.c1613478928@nixpkgs.nixlore.dev>
In-Reply-To: <178714@nixpkgs.nixlore.dev>
References: <178714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178714#issuecomment-1613478928
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like silently ignoring the error. Do you have an example where this behavior would be preferred?
