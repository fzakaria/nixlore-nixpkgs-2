From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Mon, 08 Aug 2022 12:50:49 +0000
Message-ID: <185234.c1208086731@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1208086731
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH this all looks very confusing. I understand why you did it that way, and I still think it's cursed by knowledge of PLT and implementation details.

What about just saying: option -> option, definition -> configuration?

Then you can define (or better: declare) an option, and define a configuration.
