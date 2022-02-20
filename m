From: "bojanrajkovic" <bojanrajkovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Sun, 20 Feb 2022 16:50:45 +0000
Message-ID: <105221.c1046277513@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1046277513
X-GitHub-Login: bojanrajkovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this problem as well — the base agent works OK, but anything that requires a Python package doesn't work at all. @xvello, did you ever figure out a fix for the rt-loader helper library?
