From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: rename unused bindings to _
Date: Tue, 07 Dec 2021 21:06:31 +0000
Message-ID: <149414.r825774905@nixpkgs.nixlore.dev>
In-Reply-To: <149414@nixpkgs.nixlore.dev>
References: <149414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149414#pullrequestreview-825774905
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, the previous identifiers had some documentation value. Maybe we could use `.overrideDerivation (_oldAttrs:` as a compromise?
