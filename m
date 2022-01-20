From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-markdown: replace ikatyang parser with MDeiml parser, tree-sitter-*: update all
Date: Thu, 20 Jan 2022 20:00:25 +0000
Message-ID: <154767.r858743078@nixpkgs.nixlore.dev>
In-Reply-To: <154767@nixpkgs.nixlore.dev>
References: <154767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154767#pullrequestreview-858743078
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm, the current markdown parser is really buggy. As example, opening an empty markdown file raises an error.

Reviewed-by: ck3d <ck3d@users.noreply.github.com>
