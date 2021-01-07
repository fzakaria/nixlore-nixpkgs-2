From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.48.0 -> 1.49.0
Date: Thu, 07 Jan 2021 21:08:23 +0000
Message-ID: <108635.c756385264@nixpkgs.nixlore.dev>
In-Reply-To: <108635@nixpkgs.nixlore.dev>
References: <108635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108635#issuecomment-756385264
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not test bootstrapping from the same version, and it sometimes breaks: https://github.com/rust-lang/rust/issues/63911 https://github.com/rust-lang/rust/issues/54322
