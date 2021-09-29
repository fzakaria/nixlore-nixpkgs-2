From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.markdown-preview-nvim not working
Date: Wed, 29 Sep 2021 00:02:23 +0000
Message-ID: <137239.c929709426@nixpkgs.nixlore.dev>
In-Reply-To: <137239@nixpkgs.nixlore.dev>
References: <137239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137239#issuecomment-929709426
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to README https://github.com/iamcco/markdown-preview.nvim/#install--usage
The extension requires a `yarn install` to populate the `node_modules` first. But we currently simply download and unpack the source code.
I'm curious about how it works at the first place.
