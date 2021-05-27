From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Thu, 27 May 2021 21:50:10 +0000
Message-ID: <121583.c849965168@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-849965168
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thoughts/impressions on naming:
* For the general abstraction 'extension registry' seems a preferable name over 'marketplace' which could be a reference for a Microsoft product/marketing offering and it's not as specific name and marketplace also relates to trading which is not the case.
* I was considering 'code' to refer to both VSCode, Codium, or any other variant of it. But it did not seem right. Ideas?
* Ideally we should avoid unnecessary abbreviations. It hinders reading. A long name is preferable over a hardly readable abbreviation.
  * MKTPLC -> marketplace

Hope this is not too much nitpicking/bike shedding. :-)
