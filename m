From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Fri, 05 Jan 2024 21:25:22 +0000
Message-ID: <241247.c1879274672@nixpkgs.nixlore.dev>
In-Reply-To: <241247@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#issuecomment-1879274672
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for the regression. I though I had tested this change without setting `webHome` but it's clear that my testing was insufficient. I believe https://github.com/NixOS/nixpkgs/pull/278975 should fix it.
