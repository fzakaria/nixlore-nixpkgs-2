From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Sat, 14 Nov 2020 04:14:32 +0000
Message-ID: <103554.c727141334@nixpkgs.nixlore.dev>
In-Reply-To: <103554@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#issuecomment-727141334
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `flatbuffers` rather than `pkgs.flatbuffers` [appears to fail](https://gist.github.com/GrahamcOfBorg/9929826f217b6d1e43133bc65aa1539d). Reverting that change.
