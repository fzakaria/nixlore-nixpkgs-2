From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ipyvuetify: 1.8.2 -> 1.8.4
Date: Thu, 23 Feb 2023 12:10:43 +0000
Message-ID: <189490.c1441654596@nixpkgs.nixlore.dev>
In-Reply-To: <189490@nixpkgs.nixlore.dev>
References: <189490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189490#issuecomment-1441654596
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's what i've checked
- Changes ([diff](https://github.com/widgetti/ipyvuetify/compare/v1.8.2...master)) seem pretty trivial
- [example notebook from repo](https://github.com/widgetti/ipyvuetify/blob/master/examples/Examples.ipynb) works
- `import ipyvuetify as v; v.FileInput()` works from both python3 and ipython
