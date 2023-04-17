From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:45:11 +0000
Message-ID: <225401.c1511188818@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1511188818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I noticed that Deployer has a unique release workflow, which involves making a commit, applying a tag to that commit, cleaning the repository, and committing the PHAR file on that same commit. Development then continues from the parent of that tagged commit. This process is illustrated in the attached image.

Did you try to talk to upstream to stop doing such shenanigans?
