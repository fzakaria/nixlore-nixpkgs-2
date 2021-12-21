From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.11] libjpeg: 2.1.0 -> 2.1.2
Date: Tue, 21 Dec 2021 08:50:06 +0000
Message-ID: <151521.c998585581@nixpkgs.nixlore.dev>
In-Reply-To: <151521@nixpkgs.nixlore.dev>
References: <151521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151521#issuecomment-998585581
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The bumps were focused on bugfixing.
- I see no risks in upstream reports since then.
- Quite a few distros have 2.1.2 already: https://repology.org/project/libjpeg-turbo/versions

So I took the whole update instead of trying to fix the CVE only.
