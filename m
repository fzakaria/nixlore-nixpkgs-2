From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmer fails to install on aarch64-darwin
Date: Mon, 20 Sep 2021 12:09:23 +0000
Message-ID: <138538.c922869959@nixpkgs.nixlore.dev>
In-Reply-To: <138538@nixpkgs.nixlore.dev>
References: <138538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138538#issuecomment-922869959
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you tried adding `gcc` to `checkInputs`?
