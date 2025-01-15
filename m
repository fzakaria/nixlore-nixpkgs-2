From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Wed, 15 Jan 2025 15:32:33 +0000
Message-ID: <195231.r2553058484@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#pullrequestreview-2553058484
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I got it to build locally, but I am not satisfied with the solution of symlinking the frontend before building the `app.asar`. There might be a better solution, but I don't have enough knowledge to provide one. 
I would love to see progress on this and get this merged :)

On a side note, the current (25.05) release notes should probably be updated instead of the 24.11 one.
