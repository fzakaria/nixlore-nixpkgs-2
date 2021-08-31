From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium headless / chromedriver (Selenium) does not work inside nix sandbox
Date: Tue, 31 Aug 2021 11:50:50 +0000
Message-ID: <136207.c909163874@nixpkgs.nixlore.dev>
In-Reply-To: <136207@nixpkgs.nixlore.dev>
References: <136207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-909163874
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would the Chromium bug be?

That the error message is `Zygote could not fork: process_type gpu-process` without detail (not making clear that lack of fontconfig is a problem).
