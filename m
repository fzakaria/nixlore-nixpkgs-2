From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's impossible to define imports for default specialization
Date: Wed, 13 Sep 2023 15:50:25 +0000
Message-ID: <254579.c1717894997@nixpkgs.nixlore.dev>
In-Reply-To: <254579@nixpkgs.nixlore.dev>
References: <254579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254579#issuecomment-1717894997
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find the definition for `disabledImports` nor a usage example anywhere: https://github.com/search?q=language%3Anix+disabledImports&ref=opensearch&type=code

And it doesn't build:

```
error: The option `specialisation.no-nvidia.configuration.disabledImports' does not exist. Definition values:
```
