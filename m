From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmer fails to install on aarch64-darwin
Date: Mon, 20 Sep 2021 12:52:37 +0000
Message-ID: <138538.c922899113@nixpkgs.nixlore.dev>
In-Reply-To: <138538@nixpkgs.nixlore.dev>
References: <138538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138538#issuecomment-922899113
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gcc` to `checkInputs` results in the same output I mentioned in my comment above (`unrecognized command-line option`).
