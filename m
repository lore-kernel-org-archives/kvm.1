Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998221;
	b=BYKdjKOIAO4eKwwnIzV4ZGcBheOAKl4WOegjRyjkM4VWV2j2RbVb1ogbFiVSEXQdGJdw
	 ezY9sluM4nyJOxfzZvUD9FXOadwANypyzXF+yGTG2/bfNgwym7OHStneiZcTQevZr7AYj
	 uf5zXCZ6oYYkEtIwYZXoPdYWmiS6CeHF/ng/JpHWkyWqge013Q0XAng4bPAFa2NPAHghs
	 YG/oI7tKjYvUbbPIZ8z0RXz0Kn83UyWQ5YhdKs2Mz6UepO5L+MtupsD0YRF6q7i10R/x1
	 6RFKe1ry6UYMG005qDeO73U02YYXQxOURo+KgCrNJx1SxPHysByiOA2+1qyznm5eY/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CUxVG4KzVRpKuSA3Z0528LLxYUKuGih/257Foh8SZwQ=;
	b=qoTH9dPxglZaB7XB8rtRUGYwJHuHlCVDZXtMS3hZlcd+IumCwQ1PVlIfNxALiXmMwrUp
	 vlIUajqd9IbL8wKjKnt3GK/q21cDUCugJxu+/BgfCEoSQah3N4N1WfS9vBPRGnPldHXAK
	 5ytOomQ00neDdYxYk7gpADsp7ytA90NuLbXx34SW5nIXgpYKtiscGHQtzbpUs8q4V6S0j
	 wOUojbLWZtWO0bGMs8dCVlpPUI2uWA0VmnjjA6H2nksXeu3xj7IvnEv+GfsGHdNfvr5u8
	 RHHZI7ySclNYafDz73rJsIY4AH8rpem6D8SjuIXyYkMHkdrbentDhb9VLq+cowHzWYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nzQbdHLA;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F713606A329
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 14:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F713606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nzQbdHLA
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94a7cf5badbso104032885a.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 06:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796998220; x=1797603020; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CUxVG4KzVRpKuSA3Z0528LLxYUKuGih/257Foh8SZwQ=;
        b=nzQbdHLAwoBGr5J4iO2/O8SiJHFG2O8CriIxJ8d605/vj+crkirz+JeBiCgwtT09eE
         jgTw8dakjjn4WHf5EReS41QlP5YKdxWQ+CmXlThsahU0LmBGqtX0XQd4gAAW/JTOPFyG
         5dNkIAd4+6zgOjYMdjPUrgZJ7neevPNxu1p1PwmfeKbW2mLQw7yv1uwXWy8lRBthe6l4
         u/qnY2EjRx1CJXBIFx6ThPE/R3Gj3ruCglOupDePRDuHBdqwRTDJsxELDFvcyVM8DHHO
         uDEmehlUnWU46rx8PhPyVVA5X22ei0BpHYcz3o4yk7bHQVN9O8MJX66dUsgJ4qo/z5Uo
         OgAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998220; x=1797603020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CUxVG4KzVRpKuSA3Z0528LLxYUKuGih/257Foh8SZwQ=;
        b=hnqk8YYMp2I02brUZCdxQ/H0enJqM9RaU/YYYK8UGXkXEAgRyDrpVibzkr6//2UCcT
         xtmZuF0rYykLp9ixPA1UFTZpt9+/odTILa/89iTfiqIX5r+Qx75G2hUInOAv8/KR3KnA
         ZN4pNU0SReHt/znk96UPU5r96SyIxrBSULgXQtIMYvdQc66Cv7H0OSyiqU3y41MGxhNo
         1AmfoDDPaFXcIVwMruUHbBm1QojgqQf0RJ0QHEBoND/w/y/HaJLPmtBPB6LpMKj+bIUr
         xrBB/3UTeiY4TMkTT75t/aHITuPL4sCdaPCS124U9pQ2+QDvf5fRDBzfTJP8pHKCcFBN
         dE7g==
X-Forwarded-Encrypted: i=1; AL+hErFb+abJDliNNeLaAycGimSLf9g4K1HThTWIF6o8GoD1ztn4dFg9N0F1079+5IxaFBGZJ4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/h1SrU5yhXqyLXfmd6zC/yok//43rjYA7eHmrQcUYP17fb+q0m
	k9c2+JRhqcmNQImihZ4BYq71RFslMN3nB3u4kuiSFaEEZmFeJ9my3eENyCe+c6Ow3SM=
X-Gm-Gg: AZFdTZdbvhyoxregmBoNig4kkJJcbOqrp0ttxdj+YGM8JtjEroesoZDZIdez3RZIE1B
	8U1fyLU6usIyxb5tgeB6+DwoJOLmviJXHzaGj2gm32v/J6vTTcYkJ2Uf5Fj3gHjivlb4vkpxxYF
	Rd6LrKvMaz1TRjbtBp8f+lbU4b6qhSKp2n+y/S2UlIOudHHvuWlw57OOq3pd8NG57SmZODzcqrd
	lcImFo9yXUo2PBgIaMzf/foc9Z3amaPlN5ROxuuwSscGmA3KwhMQUlUl8LEBkHBixo/BZi55fxz
	IWDYdtqMLEFqrWyVhYYMuTFofnUVrZPojDWoIQSp7x2dEaFufkvGyhvj/pElGm+KZi/f1eMEiMh
	E2U4JUrvBOMs19MH5e++aXb9ENa2jXIpeSraTUnGU0rehWL2ng1MUOOh10BbcE6xrGhT+sn5pwJ
	mGdzURSONXzBP0EyxXxn3PO1aroJ8zezkB4WMJj8kER/s2K/KMpuZcWv8ywltm5ENYNhw2mSilR
	W9jyB4FbcZ6XNJtuDhQywmAjjaoB30r5cJkVVu7tUN2nf2aa+y1d2R3kyLRAHFHvMI5EP/FHm+l
	/jqHT3YacDeOJgbxNNxTRBin+h7w86oZO1PVcF7JwBcGZxSWW+enqxHYdzO4UDvrGDFSJZJ1T54
	LVxRwaFo5UGDq1y/vdwoUv2S7fydb9hA=
X-Received: by 2002:a05:620a:4045:b0:949:698f:8beb with SMTP id af79cd13be357-94aece17608mr247268385a.5.1796998220094;
        Fri, 11 Dec 2026 06:10:20 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c15f4asm246262885a.25.2026.12.11.06.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:10:18 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc1KD-0000000Cpjr-3DvZ;
	Fri, 11 Dec 2026 10:10:17 -0400
Date: Fri, 11 Dec 2026 10:10:17 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261211141017.GC2497031@ziepe.ca>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
 <20261209130025.GB1074888@ziepe.ca>
 <f3377462-7e89-4d7b-ae1f-b09e43746726@amd.com>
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
In-Reply-To: <f3377462-7e89-4d7b-ae1f-b09e43746726@amd.com>

On Fri, Dec 11, 2026 at 11:24:24AM +1100, Alexey Kardashevskiy wrote:
> On 10/12/26 00:00, Jason Gunthorpe wrote:
> > On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
> > > > It is not multiple devices, nor is it locking "in flight" it is you
> > > > cannot disturb the VM's context from the host.
> > > > 
> > > > The host cannot fetch measurements while a VM is running if that fetch
> > > > will cause the VM state to be mutated. Very simple statement.
> > > 
> > > I get the statement. And the state is "digests". What I miss is how
> > > the host can mutate the state to corrupt the guest. I am missing
> > > some assumptions here or I badly misunderstand the specs.
> > 
> > Guest triggers a collection
> > Host triggers a collection
> 
> Here Host should stop and wait until it sends the digest to the
> guest.

It can't, the guest is not required to issue only one digests call, it
could do more than one and the digests are not allowed to change
between calls. Right?

> Because it is lot more likely that it is not Host but Guest#2 which
> triggers the second collection.

WTF is guest #2? See my email to Elena, it is fully broken if guests
can cause digests of each other to change.

Each and every function gets its own digests storage. That is
essential!!

> > No way, the device is free to change its measurements on every fetch,
> > you can't guarentee the digests will match like this.
> > 
> > You must block host measurements once the guest can view the digests,
> > or provide an API for the host to do a collection without updating the
> > digests.
> 
> I see digests as 1) a trusted component of the measurements 2) an
> optimization to know if measurements are still valid. Correct me if
> there is more.

It is not #2 at all.

The only purpose of the digests are to provide an authenticated
channel for the TSM data that flows through the host because of how
DOE was designed.

> When the measurements change on every fetch, why is the guest happy
> with an old digest vs fetching the new measurements every time? I
> struggle imagining such device and if we want to ... reattest it on
> the go?...

Measurements are really only a point in time thing, you capture them
and use them. If you capture them again they can be different, but the
first capture is supposed to constrain what could be in a later
capture.

> I remember your colleagues asking me if we can read new measurements
> every time from the device, then the 2) goes away.

You must always read fresh measurements, the guest supplies the nonce,
the nonce is random every time.
 
> Anyway, the PSP fix I am thinking of now is modifying the PSP's
> DEV_MEASUREMENTS to take a TDI context (in addition to the DEV_CTX)
> and store the digest in there (+special case of TDI_CTX=0 to say "it
> is the host's digest"), this should do, right?

That broadly makes sense and matches the API that ARM has so I'm
confident it will get things much further along.

But there is this 'tsm provided nonce' flow we haven't worked out yet
as well. Hopefully next year I will learn more about this.

Jason
