From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Mon, 13 Jul 2020 22:38:20 +0000
Message-ID: <91825.r447281970@nixpkgs.nixlore.dev>
In-Reply-To: <91825@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#pullrequestreview-447281970
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for your first PR :tada: 

Looks good, binary seems to work, just two small changes :)

Also, it's common to add a new maintainer in a separate commit. Please split your commit into two: `maintainers: add paulperegud` and `bee: init at 0.1.0`.
