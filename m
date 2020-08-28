From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expo-cli: init + implement overrideNodeAttrs
Date: Fri, 28 Aug 2020 07:46:26 +0000
Message-ID: <96509.c682381592@nixpkgs.nixlore.dev>
In-Reply-To: <96509@nixpkgs.nixlore.dev>
References: <96509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96509#issuecomment-682381592
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I am not sure whether it is the correct direction to add these language/framework-specific overrides (see https://github.com/NixOS/rfcs/pull/67#discussion_r448127555) I do think the implementation in https://github.com/NixOS/nixpkgs/pull/87394 would be preferred over us implementing our own ones every time.
