From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 11:15:08 +0000
Message-ID: <105007.c734237883@nixpkgs.nixlore.dev>
In-Reply-To: <105007@nixpkgs.nixlore.dev>
References: <105007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007#issuecomment-734237883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a convention we use in most of the manual to reduce the chance of conflicts but some sections like BEAM did not follow it. Hopefully, `beam-` prefix should still be unique enough. Also at this point, I do not see much benefit from changing this, it would only break existing links from the wide web.
