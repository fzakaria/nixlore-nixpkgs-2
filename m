From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: change config type
Date: Mon, 18 Oct 2021 02:37:57 +0000
Message-ID: <141555.c945314296@nixpkgs.nixlore.dev>
In-Reply-To: <141555@nixpkgs.nixlore.dev>
References: <141555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141555#issuecomment-945314296
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the type to `attrsOf (attrsOf anything)`, should we merge this? I want to get this in before 21.11
