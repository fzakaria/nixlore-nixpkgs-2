From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert weechat docs to commonmark
Date: Mon, 30 Nov 2020 05:19:08 +0000
Message-ID: <105322.rc532352828@nixpkgs.nixlore.dev>
In-Reply-To: <105322.patch.aa7493063a58@nixpkgs.nixlore.dev>
References: <105322@nixpkgs.nixlore.dev> <105322.patch.aa7493063a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105322#discussion_r532352828
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/weechat.section.md b/doc/builders/packages/weechat.section.md
> @@ -0,0 +1,85 @@
> +# Weechat

Missing anchor:

```suggestion
# Weechat {#sec-weechat}
```
