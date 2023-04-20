From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package sets within derivations (i.e. `python3.pkgs`) are not spliced
Date: Thu, 20 Apr 2023 18:22:05 +0000
Message-ID: <211340.c1516760316@nixpkgs.nixlore.dev>
In-Reply-To: <211340@nixpkgs.nixlore.dev>
References: <211340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211340#issuecomment-1516760316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Potential Solutions

### 4. Reconsider whether or not splicing was a good idea

There has got to be a simpler way of doing all of this.  The fact that splicing breaks randomly in weird ways and hardly anybody understands it is a major contributor to people hating on cross compilation.  There has got to be a simpler way to do all of this.
