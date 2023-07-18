From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNodePackage produces `ENOTCACHED` when referring to the same package via different hashes (?)
Date: Tue, 18 Jul 2023 22:39:01 +0000
Message-ID: <223964.c1641080360@nixpkgs.nixlore.dev>
In-Reply-To: <223964@nixpkgs.nixlore.dev>
References: <223964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223964#issuecomment-1641080360
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox Yes, [look here](https://github.com/oddlama/immich/) if you need it right now, but beware that this isn't 100% finished yet (some runtime deps are still missing). Once finished I will upstream this into nixkpgs. (The draft PR #244803)
