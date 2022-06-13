From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.1 -> 0.25.2
Date: Mon, 13 Jun 2022 03:40:14 +0000
Message-ID: <176719.c1153430130@nixpkgs.nixlore.dev>
In-Reply-To: <176719@nixpkgs.nixlore.dev>
References: <176719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176719#issuecomment-1153430130
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test failure you worked around is not related to this update or even to kitty. The same failure also happens with alacritty for example. Do you know when the failure was introduced?

Caused by https://github.com/NixOS/nixpkgs/pull/171280. I submitted a workaround in https://github.com/NixOS/nixpkgs/pull/177461.
