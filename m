From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 21:23:27 +0000
Message-ID: <244696.c1646251932@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1646251932
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the best way forward? Is this PR worth it?

I would say the regular update is worth it, but I'm not sure about the `MIN_TIMESTAMP` stuff, since it might break other tree-sitter consumers
