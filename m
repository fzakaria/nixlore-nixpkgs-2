From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cannelloni: move cmake to nativeBuildInputs
Date: Mon, 12 Jun 2023 14:49:28 +0000
Message-ID: <237358.c1587501479@nixpkgs.nixlore.dev>
In-Reply-To: <237358@nixpkgs.nixlore.dev>
References: <237358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237358#issuecomment-1587501479
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍
What's the material benefit of using nativebuildinputs for a c/cpp derivation? Does this just mean that cmake isn't pulled in as a dependency of the built derivation?
