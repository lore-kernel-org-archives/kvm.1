Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736759;
	b=LB6AzKj2F/LJqmrNEODOF7mj5EcBqEb7U2zd5+2JN+EFmDyRDyP8mIyqeiJ20T40oCCU
	 Mk4VDEmledjrvW2hwGA2ugVARVheTx1d5f7FgGvx61/VggtEf3u6uqBlkpASOY2tp0GfW
	 rsE4tgD8DcygLuwkmebVNLKtR1/zPlol56FnOHv4T5HMvo8xXfOvDcyz69yxOoQlvLOti
	 yrsedYHAeLWd59xUiuds/aYIa+TuAzDP8FvXYOcVm8q0lafglkLtJVhzIlxp3bjLBqqQ5
	 1OPDGtErK5YHSNAfxgudwlx4+Aj3Dn2rC5bWnWw+t+gJ5JsppI/Py7SXYeLxQvg4kfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
	b=UMexlbWncuiZahzJjTyuEtFAQvjEHK7TzyW0xeofxSALU/UnF6+4xq2aBBgFIl0VQ8Fi
	 RGG9tF0WiigfuLSjwuNo/8aDGv0RQB/VjAmQ3CP/f1whoJfJdHxwKlg+gmCYeC9SEmwtV
	 x1YaKKRQYBCFM8a9dlBNWQRrDU1UDT+NZlNBLx/OZVZwUffCTYFecqOHWETfLGEohV2uO
	 cvHXa2h/2b92avXBV8EryPGOHBRx26liq950lnF+doMpeTO4p9UTKxyZramdQBcJ/RbMn
	 ddI3kjoMnnG/jyjNJ0zCV1RuJ5SkoQaVoN7rdgXhndEQZLI9fOPR0Z+EaXvbKk11HAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KbeynZK9;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA25606A333
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 13:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA25606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KbeynZK9
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f2f2edb19so440083485a.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 05:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736758; x=1797341558; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
        b=KbeynZK9IG8FNufbfP7M/Hv9xqRIQ3WuRql0vp5q3ucZ3GcRkrGwLw6/pwzwBui0kC
         DyGw75jvEqDhVZiv8Zr4joghpn7Qno+p4EDKaYlOYWaKYX0eIgsjBUaKSXp1eD7Syp/Y
         vjLHFq3nUsZLo6uP5anb0JXvT/e6dPbUfd4+6gJ1+kAz7/fW6YKuA+waZ+QUhpSzjgbU
         TSRNumN2mjga4aWj4wu2TdPoIchLj0u7sQG8HlOsrZKjhKCB4YKIhHReXsCPFgl/ADkN
         ZqiD2/AkF74iHrGUh9+wYJCWley7BRv+8OoJHqmn2MR7m3N1m7o/W68zugvgq1F+A51x
         Z2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736758; x=1797341558;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
        b=JI1l1k9BS8dx5BUJw/m/NcEoDXiHonb0+FKQks+NspgCdpqGWmxXWc63SHJF9+7veB
         tzLyA2AK09PnQAkWepUmBp5isNhz+tfiJhZhzucBBc63P/4tQIPF8a664psjC42LpgRI
         +cR/eqWmg6fgVo1LuIgK8o2X+p9KFaSr5JZPi1Cbo/KSpXgP5f4ZIsyoK8caYqXSxNCL
         bKTwf5dr3WFeFWYm17Cp00lJH1DYMva7AkeyNV3sftbPs0gBjeol/WAyIVPddh2ZJLWm
         Hkgl6d8B/RJw9PgVxuJ4e9BQl36lBNodjhlMA+RlY/+ecvnXrn6XpTvm81iO107xcJ0T
         z7DA==
X-Forwarded-Encrypted: i=1; AL+hErGdMk753a2MYotKFD8cqtqC+AGyqIpLSHU2xO7GVvDysu9MYyYYdYxcB+ej8Oqu6m0aiVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iYUTwn0oo5xXbjekhzuyOkZZrvo1/dLP0HJunfR34+a607FhO
	W5knAeqdgeeYGYGu27LPRcdwXsuLwIpZXrKF0U8mrMyseX7ojrv61MMRTzlXCoXXw6g=
X-Gm-Gg: AZFdTZdgLwcIIT2W6kwFsnq2ulcpS9IR/yLjozxhSdRPBbGpmHBgyoEcwHr9OVuXQ/G
	5YMskbJ6JA3iYM90LCA5S+M3Ny8aUUhtW74X1S9ndDYULSYl2xdqOKPvIxplzJhQ3IbgGrZSp6k
	ZfULZjv+ynG/okM8L7OzRyZ8rcWaAnJnL8zlciieN2COE4HJLQZWCoPxwJnui3siRALi3zLWy2Q
	UeY4lUxmR6xChv09G3q+xsog6cPkwKrehwHZreGbsJlHB3hqw+vzhRAkIYW7iR9mgDhiuPck5Jz
	saloqvRgE6DpMWZpU2CJHD6YrqCNfwcJbGsbZyc8d7WygpNNjaqlV/nLq2Sf6Ym5ppcHf940ax4
	3CCNyhUtkkuoRPayPAfKIm10umcbSxIs7HmFIS39VjRwgrpnQ6gaHSAryslsbF+9g0/X99okNmt
	3C2YkdAt1bbToJ2dHivNdnImoYo6ZNEghT+99Zqi8mwEC66Fikj5/CxPA8yPXUGKqd256Z/fHkl
	PUwWLVifJeqkYw+DSeH85/srCH/+1GWaoXitxnR31QZ2DyMM0Qreg/T6Z6FOsEQsmil8V3hQR5c
	YS3ksLlcKXDr9AZB/PrpJc49XwMpYS2MFcb5jgebbTYA9uv0y+3gBn7kky+NlICwCmTuQ7LBH/h
	yYSjXYpJTsDzDS5FzjgQ2YZziHn3z/1g=
X-Received: by 2002:a05:620a:6606:b0:949:6775:470c with SMTP id af79cd13be357-94a8267e33amr1899478385a.9.1796736757851;
        Tue, 08 Dec 2026 05:32:37 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5180a5sm1176045285a.38.2026.12.08.05.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:32:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavJ6-00000003PUr-1QBI;
	Tue, 08 Dec 2026 09:32:36 -0400
Date: Tue, 8 Dec 2026 09:32:36 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261208133236.GU1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
 <20261207161507.GP1074888@ziepe.ca>
 <axfclvint6AYbKTb@FV6GYCPJ69>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axfclvint6AYbKTb@FV6GYCPJ69>

On Tue, Dec 08, 2026 at 02:13:03PM +0100, Jiri Pirko wrote:
> Mon, Dec 07, 2026 at 05:15:07PM +0100, jgg@ziepe.ca wrote:
> >On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> >> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> >> From: Jiri Pirko <jiri@nvidia.com>
> >> 
> >> [..]
> >> 
> >> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >> >  name rather than 'ccel').
> >> 
> >> I renamed "ccel" format to "tcg-event-log"
> >
> >I'm not sure this is fully best, tcg-event-log is a data format
> >
> >but ccel/acpi/dtrm are who created the log, and userspace does need to
> >know that, I think.
> >
> >Maybe tcg-event-logs is a new class and the format is the ccel ?
> 
> Does not sound good to me to have it as class. It is a format of data.
> CCEL/DTRM/etc is then kind of a "profile". Describes what is encoded
> within. I did asked Claude to do a little reasearch in this area, this
> is the result:
> 
> +---------------------+------------------------+-------------------+-----------+
> | Device              | Object                 | Format            | Profile   |
> +=====================+========================+===================+===========+
> | TDX guest           | firmware log, found    | tcg-event-log     | uefi-cc   |
> |                     | through ACPI CCEL      |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | Arm CCA realm       | firmware log, found    | tcg-event-log     | uefi-cc   |
> |                     | through ACPI CCEL      |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, UEFI       | firmware log, from     | tcg-event-log     | pc-client |
> | machine             | ACPI TPM2 or EFI       |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, Power      | firmware log, from     | tcg-event-log     | pc-client |
> | guest               | linux,sml-log          |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | SVSM vTPM, SEV-SNP  | firmware log           | tcg-event-log     | pc-client |
> | guest               |                        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 1.2             | firmware log, SHA-1    | tcg-event-log-1.2 | pc-client |
> |                     | only                   |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, after an   | DRTM log, from the TXT | tcg-event-log     | intel-txt |
> | Intel TXT launch    | heap                   |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, after an   | DRTM log               | tcg-event-log     | arm-drtm  |
> | Arm dynamic launch  |                        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, TCG D-RTM  | DRTM log, from the     | tcg-event-log     | tcg-drtm  |
> | platform            | ACPI DRTM table        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> 
> In future, there may be more formats to come, like tcg-cel-tlv,
> tcg-cel-json and others.
> 
> Note that one profile may be allicable to multiple formats.
> 
> Makes some sense?

I don't mind a 3rd classification enum, can probably use it elsewhere too

Jason
