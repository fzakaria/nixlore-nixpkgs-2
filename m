From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goku: cannot find /bin/joker
Date: Tue, 24 Aug 2021 15:38:38 +0000
Message-ID: <135425.c904752200@nixpkgs.nixlore.dev>
In-Reply-To: <135425@nixpkgs.nixlore.dev>
References: <135425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135425#issuecomment-904752200
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source of the problem found here: https://github.com/yqrashawn/GokuRakuJoudo/blob/0186eee673da967046631e34d929d39f4651c853/src/karabiner_configurator/core.clj#L40

Should be relatively easy to force it to always use our `joker`, but I don't have a Mac and I don't know Clojure
