From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: importing numpy fails because libblas.dylib cannot be found
Date: Fri, 24 Sep 2021 18:44:36 +0000
Message-ID: <136256.c926846776@nixpkgs.nixlore.dev>
In-Reply-To: <136256@nixpkgs.nixlore.dev>
References: <136256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136256#issuecomment-926846776
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed now that both #135493 and #136535 landed on master.
