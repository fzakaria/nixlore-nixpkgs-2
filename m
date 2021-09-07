From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitsas: 2.3 -> 3.0
Date: Tue, 07 Sep 2021 10:09:59 +0000
Message-ID: <136887.r747795035@nixpkgs.nixlore.dev>
In-Reply-To: <136887@nixpkgs.nixlore.dev>
References: <136887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136887#pullrequestreview-747795035
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and launches (Both the app and the changelog are not written in English so cannot test much, but with some random clicks the app didn't crash, so LGTM), Used Google translate to check the changelog, seems good.

got an `Kitsas.desktop` file in my `~/.local/share/applications`, I will assume this is expected. 

![](https://user-images.githubusercontent.com/20080233/132326437-1ce7f59d-f982-4afd-9697-8885e0d1c827.png)

> The update is recommended for all users
> 
> However, the update is compatible with previous versions of Kitsa, so that new features for invoices made with this version will not appear when you open invoices with older versions.
> 
> After the upgrade, we also recommend that you update your account charts according to the program instructions and check your billing settings.
> 
> For Windows versions, kitsas-3.0-install.exe is a software package that you install on your computer and kitsas-3.0.exe is a program file that runs directly (without installing). The Linux AppImage package now requires Ubuntu 18.04 or later.
> 
> Home page with information about paid support and additional features available for the program at kitsas.fi
> 
> We are happy to receive feedback at returne@kitsas.fi
> New features
> - The program's interface has been translated into Swedish, translated by Holger Koroleff
> - New implementation in invoicing
>   - Invoice date configurable
>   - Customer and apartment-specific invoices (in the cloud)
>   - Compensation billing (in the cloud)
>   - Additional information fields for subscriber, seller, order date, order number and contract number
>   - Space for a separate invoice breakdown
>   - New invoice layout
>   - Recurring invoices (in the cloud)
>   - Address structural implementation
>   - Support for foreign addresses
>   - Additional information per line
>   - The payment method for the invoice is card payment
> -  New implementation of account statement posting
>   - Opportunity to make your own receipt from the line of account statement
>   - Posting a Credit Statement 
>   - Posting a Standard Reference on an Account Statement 
> - New implementation of PDF statement import
>   - also supports Daske Bank bank statements
> - Paying an Individual Invoice with a Transfer Document 
> - VAT type Purchases of services from outside the EU
> - Export and upload an chart of accounts to a new accoun
> - Backups your own color in the accounting listing
> - Renumber documents so that your statement is first (in the cloud)
