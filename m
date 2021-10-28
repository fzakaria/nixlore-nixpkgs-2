From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J interpreter cannot find QT
Date: Thu, 28 Oct 2021 04:54:43 +0000
Message-ID: <137196.c953501477@nixpkgs.nixlore.dev>
In-Reply-To: <137196@nixpkgs.nixlore.dev>
References: <137196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137196#issuecomment-953501477
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following on to this, even on windows `jconsole` doesn't return `1` when issued `IFQT`. Thus, the `jqt` binary needs to be packaged for this issue.
