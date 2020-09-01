From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: enable static library build
Date: Tue, 01 Sep 2020 11:04:39 +0000
Message-ID: <96556.c684771566@nixpkgs.nixlore.dev>
In-Reply-To: <96556@nixpkgs.nixlore.dev>
References: <96556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96556#issuecomment-684771566
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the clarification @danieldk! :pray: I'm happy to close this PR for now. In terms of libseccomp it seems confusing that many (most?) distributions package the static library together with the dynamic one, so I thought this pattern might apply well to libseccomp, too. :shrug:
