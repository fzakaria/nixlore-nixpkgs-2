From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conservative kernel governor
Date: Tue, 26 Oct 2021 05:04:23 +0000
Message-ID: <142879.c951563515@nixpkgs.nixlore.dev>
In-Reply-To: <142879@nixpkgs.nixlore.dev>
References: <142879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142879#issuecomment-951563515
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`powerManagement.cpuFreqGovernor = "conservative"` works fine for me, with no kernel building needed.
