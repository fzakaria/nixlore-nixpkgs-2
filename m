From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: sync native-image arguments with upstream
Date: Fri, 26 Feb 2021 14:32:04 +0000
Message-ID: <114467.c786682231@nixpkgs.nixlore.dev>
In-Reply-To: <114467@nixpkgs.nixlore.dev>
References: <114467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114467#issuecomment-786682231
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks @thiagokokada
> I didn't test the binary, but the changes look good to me. Just a small suggestion, could you add a comment with a link to
> https://github.com/babashka/babashka/blob/master/script/compile ?
> Just to make easier to remember from where the options are coming

Makes sense, I will just use the specific commit to avoid breakage in the future (in case this script move places, for example).
