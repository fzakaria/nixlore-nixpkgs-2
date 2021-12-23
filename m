From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 21.12.3 -> 21.12.4
Date: Thu, 23 Dec 2021 02:40:27 +0000
Message-ID: <151805.c1000000940@nixpkgs.nixlore.dev>
In-Reply-To: <151805@nixpkgs.nixlore.dev>
References: <151805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151805#issuecomment-1000000940
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

basic functionality works.

```
* when doing a regular expression search in a note a stuck application is now prevented when the user enters just start or end markers (for #2302)
* a glitch in the custom CalDAV server settings was fixed
* added more translation (thank you amirkbrpr, wineee, seemless, mguerra, rawfreeamy, hansa2662, marterra, ivonkatran, rakekniven)
```
