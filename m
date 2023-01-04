From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Wed, 04 Jan 2023 16:33:09 +0000
Message-ID: <189838.c1371153307@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1371153307
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already check the queries for nvim-treesitter (not textobjects) which is pretty much equivalent to the table in `:checkhealth`
