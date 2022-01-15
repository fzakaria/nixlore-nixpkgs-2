From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python,pythonPackages: make aliases
Date: Sat, 15 Jan 2022 17:03:07 +0000
Message-ID: <154687.c1013716824@nixpkgs.nixlore.dev>
In-Reply-To: <154687@nixpkgs.nixlore.dev>
References: <154687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154687#issuecomment-1013716824
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I am wrong, but you removed the attribute, and then went through all the eval errors and test whether passing in `python3` worked?

This is a follow-up to https://github.com/NixOS/nixpkgs/pull/117570.
