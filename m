From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp: init at 2020-07-07
Date: Thu, 09 Jul 2020 01:10:50 +0000
Message-ID: <92675.c655836795@nixpkgs.nixlore.dev>
In-Reply-To: <92675@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675#issuecomment-655836795
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to configure your editor to work with a [Language Server client](https://langserver.org/#implementations-client).
If you use Emacs, I think [lsp-mode](https://github.com/emacs-lsp/lsp-mode) supports `ocaml-lsp` out-of-the-box. It should provide completions/syntax checking/docs/etc.

![image](https://user-images.githubusercontent.com/65531/86984957-9dad9080-c155-11ea-98f0-e3441e36597f.png)
