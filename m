From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: Enable and use naproche from nixpkgs
Date: Mon, 31 Jan 2022 13:57:45 +0000
Message-ID: <157515.c1025765013@nixpkgs.nixlore.dev>
In-Reply-To: <157515@nixpkgs.nixlore.dev>
References: <157515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157515#issuecomment-1025765013
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the whole test suite times out, and there is an [upstream issue](https://github.com/naproche/naproche/pull/8) with it as well. I will add two test cases to `default.nix` instead.
