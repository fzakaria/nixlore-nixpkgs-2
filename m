From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clojure install possibly incorrect placement of exec.jar
Date: Mon, 16 Nov 2020 18:46:51 +0000
Message-ID: <103972.c728253348@nixpkgs.nixlore.dev>
In-Reply-To: <103972@nixpkgs.nixlore.dev>
References: <103972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103972#issuecomment-728253348
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like exec.jar (or clj_exec.jar as it was previously named) was never in the right location.

Thanks for the spot and the fix!
