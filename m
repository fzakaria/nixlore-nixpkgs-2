From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: indilib: ZWO and QHY cameras aren't recognised
Date: Fri, 25 Aug 2023 14:34:41 +0000
Message-ID: <176838.c1693462561@nixpkgs.nixlore.dev>
In-Reply-To: <176838@nixpkgs.nixlore.dev>
References: <176838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176838#issuecomment-1693462561
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the `fxload` package to fx3 https://github.com/NixOS/nixpkgs/pull/208253 
 ... but the QHY is disabled in the indilib build ... 

there is an issue specifically for QHY:  
#217564 and https://github.com/NixOS/nixpkgs/issues/200154

I dropped on it but might pick it up in the future if it's not done.
