From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: "Something has gone wrong." (cannot login)
Date: Mon, 12 Oct 2020 05:16:38 +0000
Message-ID: <100030.c706866743@nixpkgs.nixlore.dev>
In-Reply-To: <100030@nixpkgs.nixlore.dev>
References: <100030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100030#issuecomment-706866743
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled chromium and was able to build. I rebootet and shutdown/start again about 5 times and had no issues logging in.

Then i rolled back to write this in chromium and directly had the issue again. Login worked at the 4. try, but the dock was not launched... so the PR looks good :)
