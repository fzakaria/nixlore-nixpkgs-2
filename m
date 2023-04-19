From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tensorflow-datasets
Date: Wed, 19 Apr 2023 19:50:50 +0000
Message-ID: <226947.c1515291756@nixpkgs.nixlore.dev>
In-Reply-To: <226947@nixpkgs.nixlore.dev>
References: <226947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226947#issuecomment-1515291756
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a gist for python39Package.  Again, missing the `click` and `psutil` dependencies:
https://gist.github.com/dmayle/367d541711ed32f2f964cdfaa650962b
