From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: init at 1.0.27
Date: Mon, 13 Mar 2023 13:41:13 +0000
Message-ID: <220724.r1337076318@nixpkgs.nixlore.dev>
In-Reply-To: <220724@nixpkgs.nixlore.dev>
References: <220724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220724#pullrequestreview-1337076318
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargoHash` and `cargoLock` should not be used at the same time, and some style nits
