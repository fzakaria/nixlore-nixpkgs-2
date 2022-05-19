From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: allow custom `submoduleWith` descriptions
Date: Thu, 19 May 2022 14:46:01 +0000
Message-ID: <173621.c1131814077@nixpkgs.nixlore.dev>
In-Reply-To: <173621@nixpkgs.nixlore.dev>
References: <173621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173621#issuecomment-1131814077
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We really need to simplify the `payload`/`binOp` logic at some point... something like

This exists to support type merging, which is a very useful feature.

Personally, I don't like to be wrong, so I prefer to ask questions. Somewhat conversely, I like to answer whereas I don't like to refute. :peace_symbol: 

> would be nice, short of a meta-type system.

We do have a type for types, or did you have something else in mind?
