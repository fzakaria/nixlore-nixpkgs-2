From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: allow use of 'generate' argument
Date: Mon, 26 Jun 2023 17:57:48 +0000
Message-ID: <239960.c1607959671@nixpkgs.nixlore.dev>
In-Reply-To: <239960@nixpkgs.nixlore.dev>
References: <239960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239960#issuecomment-1607959671
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wouldn't the generated grammar be already committed though ? I would find it strange that `tree-sitter generate` updates anything ?

It wouldn't if the parser repo does not include generated files.
