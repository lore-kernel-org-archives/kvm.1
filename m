Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821228;
	b=xWV89uu6QQ8nMkT5IjveTT2NKEI6sxbNOhABrzOldtmZUARvaHXWgJxl5TqbTiFOE3yM
	 pwCTjFgDTVu9XSQYEeFOLeBXOO+Fxb+b3ZtTivDTfiN6ZU6wDGZEmdobLGX38VeAltxHz
	 HHmGyy1yXyPBEd7RTyDpe+No64n+nwwyVuV0GpNYuYTAk+4GeAYw6Ew7gU3uC0b2haWME
	 HI7TZ7G8fABNUsSwjntd4hN0UUjUMRkZUcLVLXFpfIAWnJv0v9cd6PRgph4RLen3Pmd5/
	 z8jXivKYoLHBLXCJKo/n2gk/4yeBMDSAvXrzI11j7VQiPj7AGp3EBwq8L+dKCGnzSyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
	b=UMbGd/WQzGHF4m29jd7I1rR4RBWUW+lzOFwZY3qajWv9ehCg+R9ftNtKSVgH0qPs09JJ
	 MVKD/pvfA2dnxYoZP1L5mSCETjYwlS7ERwqZoyg2YdMwfUbAmMZ5tBZj6i0VY/KI/16bO
	 63ZX4ZRCLyCyC00e4dVMiKjuJymyppkss8A4KaYqy4whD8pR1d0/pLD9RdkPrJbfcOeIQ
	 GgUo4b4tVAJnVYLyo8fW+DQeQD4T9ou8d3Wujn6QsKaU2lazrNM9kQ42tumZ0Q1e2I3Ea
	 2su9rGKtFQotjqWgruEUmlw+meNyOa+pSKJL35qocikkD3F8KGZ732aimuA1JayHORg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nfEIsZKt;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF24C606A338
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 13:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF24C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nfEIsZKt
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e6cf94434so7068061cf.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 05:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796821227; x=1797426027; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=nfEIsZKti7Y+zTEEinY1LL8y0fxfXBH1sUgfhDCl/mePjAPcVQ97vHb3WMIg9Zvvos
         xBW37znyR251gxnbWV7mOlsscIR0w/o0StWImmQ6Ot8OeaXMZlmPa6nWXCT8usfEE1Xp
         A/Jlr988RqMVK/Ag4Tx2i+SjW86uJ6Qu4wL1DlPR9sDoUd0rxoeNKhK+vnAV5izZblyL
         MqQ3IMmUBpcg8MKqrkz0t41n5jVe7gjw+dU9ZMN1SdJWJ2JGPW+CWmPbGDjxpJeIKHT8
         4wYOWJOEGCuPRVrCtWJ1z9xfl06YH2l6B+qEi1Zp4Stc1ARz5JM8bckESKjnaK4eyJba
         G3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821227; x=1797426027;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=zK8DI+LvmPPoW/NM+/sPVltkCQiuhS3agG3rBvM0lI/PzAHCU6oSjAtK7pxYDVTFoI
         VSO/RjfU6eBOo3WFcCyIsypnA25Vch1LC9lREE2Jxqw6eMe8MNwmpIaHgbnp/bmtrVLd
         9o8Kj0bgYRSCaa2BkUj5vTeYJzqVnkA/xabgmquhfXYdG/leWml/Godtq+eU22NHmkxI
         fUIq1yA+llVo3wZo7NaT0wfnHL+lDZ4VCwkzctZSYo90wyAOxPLwh5+0bzcPqyRRCTfv
         p7PZn+2Cksh45rCxkRm8Wm5hnciNQSzyc+bL09Eq/OBGcca0k5BHAXB+vpg4EHo9e2mk
         JR5w==
X-Forwarded-Encrypted: i=1; AL+hErH4HA4EVLupYg8SPHFc+yfst7nGwwd/pbr1QCLN3llo4kVkdMCDbSzY3Lyy3HfvFPtYHko=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPLJeP0/YxDT2OnoOsjqHhQmpanmFoxYaR/Bfzc0lTtj6QQu7h
	ylLabxmzN53vAC4IfwtKJSKFx1i15W6jdB6/SibDJxJ1qxngmTKKmmaaXDcCizUaKi0=
X-Gm-Gg: AZFdTZd9YPizajTsj2rGaCTIkZWOu5xxXFlyrvchKXVdoul4cej2tCGxXREnkHQgzjT
	fTFdgB3RewGFHFP0snDNvGLNDHsZvuvyihZ5KSA0XsPeHMghnLLhwgf9/Ra4OHgAvOHMnBlLJ+z
	jb+198+AZLtxMDRTR7KjoB1tT54M9Xy4oEzxJFMhE2ZfP5gTga8siK49p53SH7QGQYq9jzwhxB4
	QpMwgBvAgVnl796xTPLbnVmy+UoQLZjL942qNgNqUQ7XArlep+iB+z+se6FjPzKpFBl5WwYE/WW
	BxSwfR7qNzNb1TXS7VasqUv2imbrfyy2HmyodU6bVL+viqdJl+ubB1zV+g1ZElYmRBGP5m4fG90
	z4IDp36QmT1DU40vIwRSRL9sbLoO8Ptrl0hosLsmso2mXGI6a0z5yfJIFWLVCmMsENVbKj5RB78
	s08sLFZblgPxbtC/fcgCBe3JTrWPViIMR8DRYaojwrWJ9vMYEvtigNVmV4AVqnV9+hGSeox4z7C
	0+eq32i2qoqJPjyWhIBqiQ5QJqZXmuAdvPtIz8mc7Cczlr9eVd1wbLAWiBhJXbxMLVikpTokD4r
	WvMucULf4A/BZ9KY/0z+hebxxHuy/Qps1anoUIzBoLtCjVzjaGfgIlt2+LLvFj8OxXsb2Q==
X-Received: by 2002:a05:622a:1f0e:b0:55d:36a7:81c2 with SMTP id d75a77b69052e-55e7d8cac11mr41223371cf.5.1796821226447;
        Wed, 09 Dec 2026 05:00:26 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c469b40sm20824201cf.18.2026.12.09.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:25 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbHHV-00000006qeA-0A7J;
	Wed, 09 Dec 2026 09:00:25 -0400
Date: Wed, 9 Dec 2026 09:00:25 -0400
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
Message-ID: <20261209130025.GB1074888@ziepe.ca>
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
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
In-Reply-To: <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>

On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
> > It is not multiple devices, nor is it locking "in flight" it is you
> > cannot disturb the VM's context from the host.
> > 
> > The host cannot fetch measurements while a VM is running if that fetch
> > will cause the VM state to be mutated. Very simple statement.
> 
> I get the statement. And the state is "digests". What I miss is how
> the host can mutate the state to corrupt the guest. I am missing
> some assumptions here or I badly misunderstand the specs.

Guest triggers a collection
Host triggers a collection
Guest read digests

Guest finds digest == host collection, fails. Guest is now corrupted
and may panic because it looks like the hypervisor is attacking it.

> The guest's TIO_MSG_TDI_INFO goes via the host anyway, the host sees
> the guest's nonce. The host sees the nonce from the guest and
> figures out that it is not the nonce which it used for the last
> measurements fetch (for another guest or for itself) from the PF via
> the PSP. So the host fetches the measurements again, with the guest
> nonce, this operation updates the digests in the PSP and the
> TIO_MSG_TDI_INFO response.

No way, the device is free to change its measurements on every fetch,
you can't guarentee the digests will match like this.

You must block host measurements once the guest can view the digests,
or provide an API for the host to do a collection without updating the
digests.

Jason
