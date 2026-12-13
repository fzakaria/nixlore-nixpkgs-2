From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai: allow local networking on darwin
Date: Sun, 13 Dec 2026 21:42:22 +0000
Message-ID: <601994.c7680920585@nixpkgs.nixlore.dev>
In-Reply-To: <601994@nixpkgs.nixlore.dev>
References: <601994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601994#issuecomment-7680920585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I ask why? Did you have failing tests and/or issues in the sandbox?

They fail to build with `sandbox = true`.
