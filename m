From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] plasma5Packages: restrict platforms
Date: Mon, 24 Apr 2023 20:44:38 +0000
Message-ID: <228016.r1398766363@nixpkgs.nixlore.dev>
In-Reply-To: <228016@nixpkgs.nixlore.dev>
References: <228016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228016#pullrequestreview-1398766363
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Few, if any, of these are actually Linux-specific.  I'd be very surprised if gruvbox-dark-icons is, for example, and Baloo definitely isn't.  Try using Repology to see if any BSDs have things packaged before marking them as Linux-only.
