From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifcfg: init at 0.23
Date: Fri, 21 Apr 2023 16:49:57 +0000
Message-ID: <225976.c1518093241@nixpkgs.nixlore.dev>
In-Reply-To: <225976@nixpkgs.nixlore.dev>
References: <225976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225976#issuecomment-1518093241
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure about this but usully we add `pytestCheckHook` to `checkInputs` to enforce running tests the nixpkgs way.

`pytestCheckHook` doesn't work here.
