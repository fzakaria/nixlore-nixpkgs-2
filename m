From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Thu, 03 Dec 2020 21:35:33 +0000
Message-ID: <94881.c738333783@nixpkgs.nixlore.dev>
In-Reply-To: <94881@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#issuecomment-738333783
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guillaumecherel It looks like `mcom` still needs `file` and other binaries wrapped in mblaze 1.0. Would you like to merge the mblaze 1.0 update and re-open this pull request (or open a new pull request to fix `mcom` off of the latest nixpkgs)?
