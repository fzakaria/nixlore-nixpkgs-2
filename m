From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srvc: 0.14.1 -> 0.15.0
Date: Tue, 07 Mar 2023 22:56:55 +0000
Message-ID: <219754.r1329683221@nixpkgs.nixlore.dev>
In-Reply-To: <219754@nixpkgs.nixlore.dev>
References: <219754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219754#pullrequestreview-1329683221
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

CoreServices needs to be added to the derivation inputs and buildInputs (in the isDarwin section).

Not sure how to handle this? Should I make another PR with the fixes?
