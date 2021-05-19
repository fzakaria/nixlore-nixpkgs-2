From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.7.4 -> 0.8.2
Date: Wed, 19 May 2021 13:09:18 +0000
Message-ID: <115034.c844090773@nixpkgs.nixlore.dev>
In-Reply-To: <115034@nixpkgs.nixlore.dev>
References: <115034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115034#issuecomment-844090773
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works fine on darwin with cvc4Support set to false. Couldn't we just assert that on darwin until cvc4 is either patched or cvc5 becomes adopted?
