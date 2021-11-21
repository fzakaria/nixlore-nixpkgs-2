From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cozy: fix dependency name
Date: Sun, 21 Nov 2021 20:54:09 +0000
Message-ID: <146799.c974894181@nixpkgs.nixlore.dev>
In-Reply-To: <146799@nixpkgs.nixlore.dev>
References: <146799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146799#issuecomment-974894181
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're building packages from multiple different python versions at the same time, the resulting shell will be pretty screwed up in my experience.
