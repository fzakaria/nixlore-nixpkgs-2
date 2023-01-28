From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sat, 28 Jan 2023 22:52:45 +0000
Message-ID: <208537.c1407505452@nixpkgs.nixlore.dev>
In-Reply-To: <208537@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#issuecomment-1407505452
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should every instance of e.g. Cargo and pip be from buildPackages, as makeWrapper is?
