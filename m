From: "ekpyron" <ekpyron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `solc` package fails during testing phase post build
Date: Thu, 10 Jun 2021 16:15:47 +0000
Message-ID: <122568.c858757791@nixpkgs.nixlore.dev>
In-Reply-To: <122568@nixpkgs.nixlore.dev>
References: <122568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122568#issuecomment-858757791
X-GitHub-Login: ekpyron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: we have removed the offending test case, so hopefully the new release we released right now, will no longer have this problem and won't need any workaround like that anymore.
