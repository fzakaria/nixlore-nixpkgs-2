From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json: fix to work with newer tasty
Date: Fri, 08 Jan 2021 15:09:23 +0000
Message-ID: <108765.c756805084@nixpkgs.nixlore.dev>
In-Reply-To: <108765@nixpkgs.nixlore.dev>
References: <108765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108765#issuecomment-756805084
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done @cdepillabout thanks for the tip about just using `dontCheck` here. Is this generally recommended for cases like this? I was a bit torn between just disabling tests and keeping the change small.
