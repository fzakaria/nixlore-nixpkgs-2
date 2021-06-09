From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup: support cross by disabling gobject-introspection and vala
Date: Wed, 09 Jun 2021 17:15:22 +0000
Message-ID: <123549.c857880980@nixpkgs.nixlore.dev>
In-Reply-To: <123549@nixpkgs.nixlore.dev>
References: <123549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123549#issuecomment-857880980
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to draft since it's better to not make the `withIntrospection` an input parameter. Rather, the check could be inlined or expressed in a let-expression. Will look at that later.
