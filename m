From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mealie
Date: Sat, 16 Sep 2023 17:48:21 +0000
Message-ID: <254260.c1722281104@nixpkgs.nixlore.dev>
In-Reply-To: <254260@nixpkgs.nixlore.dev>
References: <254260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254260#issuecomment-1722281104
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, current Mealie user here. But still just using the Docker container on my last non-Nixos server. 

They started a complete rewrite for v1.0 which is going on for a really long time now and the last releasae they made was nearly a year ago (Oct. '22). Also the old codebase was really "Docker focused" and was a pain in the butt to get running without docker due to e.g. hardcoded paths in the code. Not sure if they will do such shenanigans again for the rewrite but tbh I lost interest in the project due to their development practices and currently switching to Tandoor, which even has an importer for your Mealie backup so the migration if you are already a Mealie user, is literally one mouse click to upload a zip file.
