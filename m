From: "mfelsche" <mfelsche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.11.1 -> 0.11.2
Date: Fri, 21 May 2021 14:04:19 +0000
Message-ID: <123700.c845973669@nixpkgs.nixlore.dev>
In-Reply-To: <123700@nixpkgs.nixlore.dev>
References: <123700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123700#issuecomment-845973669
X-GitHub-Login: mfelsche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be updated to v0.11.4 @humancalico.

The errors might be coming from us switching to rust 1.52.1. Can the tremor-rs pkg express the requirement for a minimum rust toolchain?
