From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 12:08:35 +0000
Message-ID: <124055.r666259740@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#pullrequestreview-666259740
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module LGTM and I approve as is, though as mentioned I think passing a few files to `EnvironmentFile` instead of the accepting situation might be beneficial... but hey that's just my opinion.

I don't know anything about `elixir` packaging so maybe someone else can take a look at the package portion of this PR.
