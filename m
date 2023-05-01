From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pianoteq: error fetching trial packages
Date: Mon, 01 May 2023 15:59:42 +0000
Message-ID: <229307.c1529874940@nixpkgs.nixlore.dev>
In-Reply-To: <229307@nixpkgs.nixlore.dev>
References: <229307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229307#issuecomment-1529874940
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more recent hashes:

* standard-trial: `pianoteq_linux_trial_v808.7z` -> `sha256-LSrnrjkEhsX9TirUUFs9tNqH2A3cTt3I7YTfcTT6EP8=`
* stage-trial: `pianoteq_stage_linux_trial_v808.7z` -> `sha256-dp0bTzzh4aQ2KQ3z9zk+3meKQY4YRYQ86rccHd3+hAQ=`
* stage 8 (paid): `pianoteq_stage_linux_v808.7z` -> `sha256-9TEIKyzKu6fsLGLt+LOHiRHqnwZS0G+QoKw2KUzjwQM=`

I tried simply overriding these but the error seems a bit more fundamental, something about their site has changed.
