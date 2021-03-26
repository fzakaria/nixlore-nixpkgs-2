From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbstluftwm: use small asciidoc
Date: Fri, 26 Mar 2021 12:54:08 +0000
Message-ID: <117623.c808192519@nixpkgs.nixlore.dev>
In-Reply-To: <117623@nixpkgs.nixlore.dev>
References: <117623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117623#issuecomment-808192519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. `asciidoc-full` was required but not anymore.

if a feature is required which is not part of the default asciidoc it would be better to enable it explicitly instead of using -full.
