From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramSwap: add writeback device parameter.
Date: Sun, 19 Mar 2023 16:23:35 +0000
Message-ID: <222032.c1475310764@nixpkgs.nixlore.dev>
In-Reply-To: <222032@nixpkgs.nixlore.dev>
References: <222032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222032#issuecomment-1475310764
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: It's not stated that the module uses zram-generator under the hood, and I'd say that I don't really think a lot of people use multiple zram devices, so perhaps \#1 is fine.
