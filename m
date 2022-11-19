From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-copilot-intellij-agent: init at 1.2.8.2631
Date: Sat, 19 Nov 2022 16:32:57 +0000
Message-ID: <201518.c1320919923@nixpkgs.nixlore.dev>
In-Reply-To: <201518@nixpkgs.nixlore.dev>
References: <201518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201518#issuecomment-1320919923
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once that PR lands, a Copilot plugin derivation could be made that repackages the original plugin with the patched binary made in this derivation. This would allow for more flexibility, in case anyone does want to work with the agent alone.
