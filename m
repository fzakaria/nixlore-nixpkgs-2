From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reggie: init at 1.0.1
Date: Tue, 31 Jan 2023 20:38:55 +0000
Message-ID: <213451.c1411037521@nixpkgs.nixlore.dev>
In-Reply-To: <213451@nixpkgs.nixlore.dev>
References: <213451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213451#issuecomment-1411037521
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what is the bar for being merged into nixpkgs - the tool is basically a wrapper around regex substitution (a 5-liner in the average scripting language), and has 2 Github stars. Calling it a sed replacement is a bit much. That's not for me to decide though, and I don't have permissions to merge anything anyway.

That being said, I confirm that I've built and tested the tool, and it seems to work correctly.

Please squash your commits, or change the first commit to `maintainers: add yellowsink`
