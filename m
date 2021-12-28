From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Tue, 28 Dec 2021 17:54:23 +0000
Message-ID: <137939.c1002218629@nixpkgs.nixlore.dev>
In-Reply-To: <137939@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#issuecomment-1002218629
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fully agree. One thing though, please check if there are new releases so when rebasing it is up to date.

I've  checked and 5.0.5 seems to be the latest version. I've made that the default on linux and 5.0.3 the default for the rest, since at least on darwin that is the last version that works with the 10.12 SDK provided by nixpkgs.
