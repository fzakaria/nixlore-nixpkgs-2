From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Thu, 22 Apr 2021 02:11:50 +0000
Message-ID: <120010.c824487266@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#issuecomment-824487266
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this PR isn't a quick one to review and I haven't found the time yet. I'll start with one comment: with modern software like this you would think upstream would suggest running as a non root user... but I couldn't find any mention on their github project. Would you mind asking the question to upstream on what it would take to run the software as a non root user, taking advantage of systemd to close the gap?

I'll try to find the time this PR deserves for review soon.
