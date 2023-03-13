From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osslsigncode: 2.3 -> 2.5
Date: Mon, 13 Mar 2023 18:22:16 +0000
Message-ID: <221030.c1466680759@nixpkgs.nixlore.dev>
In-Reply-To: <221030@nixpkgs.nixlore.dev>
References: <221030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221030#issuecomment-1466680759
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...I suppose I could fork the upstream repo and create my own 2.5-maint branch; would that be better?

Or I could apply mtrojnar/osslsigncode@1c678bf926b78c947b14c46c3ce88e06268c738e first, and then the PR diff after. In hindsight, that makes much more sense.
