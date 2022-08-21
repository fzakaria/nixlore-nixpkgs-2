From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.diff-cover: Disable failing tests
Date: Sun, 21 Aug 2022 12:19:00 +0000
Message-ID: <187706.c1221534702@nixpkgs.nixlore.dev>
In-Reply-To: <187706@nixpkgs.nixlore.dev>
References: <187706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187706#issuecomment-1221534702
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only a couple of the disabled tests here explain why they're ok to disable. The others just list the errors and assume it's ok, but to me they look like geuinely failing tests.
