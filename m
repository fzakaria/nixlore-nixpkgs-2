From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SimpleDRM in the kernel config
Date: Tue, 18 Jan 2022 23:37:40 +0000
Message-ID: <155533.c1015931314@nixpkgs.nixlore.dev>
In-Reply-To: <155533@nixpkgs.nixlore.dev>
References: <155533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155533#issuecomment-1015931314
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: since 21.11 is already released, could this be activated? is there any reason why CONFIG_DRM couldn't be built-in (it should eventually replace CONFIG_FB that is built-in, so it's logical to have DRM built-in)?
