From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eclipse internal browser cannot open https sites (TLS/SSL support not available)
Date: Thu, 13 May 2021 00:55:48 +0000
Message-ID: <106455.c840204797@nixpkgs.nixlore.dev>
In-Reply-To: <106455@nixpkgs.nixlore.dev>
References: <106455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106455#issuecomment-840204797
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be related to Eclipse not using `wrapGAppsHook`? #72579
