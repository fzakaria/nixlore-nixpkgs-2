From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: fix youtube.com download throttling
Date: Wed, 10 Nov 2021 22:04:58 +0000
Message-ID: <145422.c965790072@nixpkgs.nixlore.dev>
In-Reply-To: <145422@nixpkgs.nixlore.dev>
References: <145422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145422#issuecomment-965790072
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada Indeed, youtube-dl is used in many places and until the use of it in Nixpkgs has switched to some alternative project I think we should try to keep the package reasonably working. Also with respect to the stable branch.
