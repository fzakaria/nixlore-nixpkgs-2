From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add build action
Date: Wed, 05 Aug 2020 08:03:27 +0000
Message-ID: <94658.c669046399@nixpkgs.nixlore.dev>
In-Reply-To: <94658@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658#issuecomment-669046399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To further improve the situation I created https://github.com/NixOS/ofborg/pull/527
It adds a check that gets triggered earlier so that "Waiting for ofborg" are less likely to timeout.
