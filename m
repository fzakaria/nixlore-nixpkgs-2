From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CONTRIBUTING.md: Add section on becoming a maintainer
Date: Fri, 25 Aug 2023 10:30:44 +0000
Message-ID: <171557.c1693146843@nixpkgs.nixlore.dev>
In-Reply-To: <171557@nixpkgs.nixlore.dev>
References: <171557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171557#issuecomment-1693146843
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevertheless the section in the manual is helpful, imo having a comment in CONTRIBUTING seems like a good idea.

Additionally I would suggest that both sources should mention that as [per comment](https://github.com/NixOS/nixpkgs/pull/251335) it might be preferrable to have the commits ordered like this:
```
maintainers: add <new-maintainer>
<package-name>: <commit message>
```
this also helps to easier squash required changes to the actual commit.
