Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691866;
	b=nac0kImaBUd648BcbXExNAW3WD3WG91nb6Wb6LgirLMhWcKGJ7dZEx5HRP1ctV6KqpD8
	 FOfIBHKolcQAtLgaxtSt56r0PdRoLwmjUkqCbCc2BCUXxOTrvmXDbU3JaYQc2VnAWN8cS
	 ovP/bEkmiVRG+eTOPw/rMddDLfKEw5/FXXQq5i2R0+NpmDvo/U4cY74Bqr8ooXipQ5z/f
	 Fdc84jCKpBhmJXBwKZnBFNSREj8Cs+HggzHN0puiJDPcGCI7KUgewa/Y0bTryj9b21V+2
	 2uFI3+uKNTmO+8xpjxXTRTqgrgpGrhwWBvlwYHaoEEDUWlynGcZlmXbELojBMuqsIig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
	b=jfu3npTrPtOzRIoh80FqFt7XnoEd/NqkDoklvN+Khc5No84eUUF8bFhBsMPKmJgd+shL
	 pfwTJrNprEr4dyvSqhjDBF97vqtr5QGNBtlDtwOaxFHlLHu+77Cifj51DyXXU3XTHEx+5
	 RbKTrIzH+ieKgpBCWO2QzWxhMa/McXTFssz0I6kIwX4L6o7Lu/A/c9bC3GyCxra88X9tZ
	 bmU8uyEly+xmoHnAvbV08b7m4wKUFs30jxTzcCR+ZrW0N9jYcfbAC7NX1zrJMKvmYFdFh
	 Bap4Je4PMqJaMTPduLnsYiuAiQnFe6FUCZPf55/UGgD8xLXgjJbr7cKVr11FXnR90lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ga68Y0dP;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D56D606A32F
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 01:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D56D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ga68Y0dP
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-536c8f958d7so31076591cf.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 17:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691865; x=1797296665; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
        b=ga68Y0dP7rLMT7tUIjaR9plRtj0qZJoc0sLdVIK8vx+aeHhSq5BgLQON3MTioTYgnv
         2knZ2QoeQsLbuq7gvCG6t86Lt97QWeIgp8aJcQn8oqbouZ8EdTuFdIMMnmHvp7xCA2ca
         l88eVzv5GRjUrSk3ktfaTFGKxCF2uR97LWBT28u5Nbm4ElnMyAhXs/Fq0UdORqhpYCHL
         Xbt1y9jXqAQDZ/Zfaf7G/ORJcAzJ0OIsOsX7dzXRnuW8QhbjzLHg4XV3ZWwRaZ2e6kV1
         2AiQa1xAHM3R3veWNUjfq8n9h28qJC/TPndHW0Zl2TdULqQOIPOcTOO/u3jSHbng7Rtb
         Fqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691865; x=1797296665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
        b=yGBf7vTv4wiSiH937nqejDC5IOYLwKjCB48Wl+9oXsHzl9z9fDkSBMZ6xJ1WAYMzIn
         i9jORO3BS4i3hFw8kmfEaQ5BYH0bd8PEtO5fJ5rsgjCvt+rZScDVl28BwSPtAIU8TJ1d
         NGUe6vLVMDnvsAjwFxWkAv3ksD7KQ9coDcUiZ/+uAGn0NVazcGUJX2f0idO3IdKLZhyh
         BkekaIw9j5zSDMl7azB6w3IgXZmY8mRStdX3z6oFqdinFtpRf9Ss8kJqW3mlP7slT+hj
         rrsBCDfT+lJBUOVvTHDHEpZZW/3dFzI+dNdmDAUCUgD55+T7F+xEm1fspk40IZub4wrE
         OMcQ==
X-Forwarded-Encrypted: i=1; AL+hErH2ODZSNKAoDWV3bZHZKH2g9urqki2cI3J1n2Ja8f44D5Yy+GRFL08ByoKiyFnbz2a3hss=@vger.kernel.org
X-Gm-Message-State: APuU4Z9I/DwSf/iccWA6UaIDgTfEKLVrvbEuiwjPSqww6bj4htIimJtt
	LxFTRRI5sZqpBLIGVeHam35GU/JecSM6qKFzlNYJnmjpaS967iLXkF26wnHm3LpZltQ=
X-Gm-Gg: AZFdTZcSYD9IEDxldQVs7QSjTqc4RxgfQz6zYHAC2M/THkm9oBNFV4qLQ9sCN2/oU8x
	1Bw7p676nDmBWVyllcm5t0NORJmRXBJrWu7e0r9KDoAJL4dp8N57vbewTPQSRZP24ZzWI/Sb6MH
	FOGOAnmaCwngfcs5IYmW6vi6B0OmuTcDrwBTjjfI/2DCruSDechONnAssZ/qD1fOzUrlot9W6Y/
	mgMSapN1PHZNWLDGY8k2S6jQO0AadolKv2+YpGRPp2fV0RYByBsrGg08mScPgLAuJ2osGX48f5s
	G6T7n83m5I85PA/zR6Wk6XoOYd4lBbm5WfNkhCswl6BEESt5+LUuEtgrJZIwlkNeOcea9kAxpkq
	UwMPbyQ6k+xPmKTE698tTCgo8J9PU6JzsQ1ZA/mSPDyOoS456FGdGHrQ1gMsxY0QIRIndUlUKkV
	c8UYejckPFW2QaHJecMa1b3nlct8ZuN1vHovz9DhgmTSpg4+RZyiuRc+q6G8+G3dSv/Dt/HQJCj
	+G+vtu/xuAI6slL8yHSLkiLSkDg6EekZh+J39jmS34M7yh9HbxjFYEzYaBEy9WzUPRPhO2SqVun
	LKyeUQJeGSASikiXObEMqSi7SXDHlvmtO0+bj3Hkyc0yBlO1C+Lbm1R2V16eJ3gnBDjn+7g8w+V
	KCTE2ihgTzA==
X-Received: by 2002:a05:622a:5c0d:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e3896b2c7mr181468671cf.17.1796691865151;
        Mon, 07 Dec 2026 17:04:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366238f3sm103669971cf.9.2026.12.07.17.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajd1-00000001lVc-1rh8;
	Mon, 07 Dec 2026 21:04:23 -0400
Date: Mon, 7 Dec 2026 21:04:23 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261208010423.GS1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 07:03:41AM +0000, Tian, Kevin wrote:
> > From: Jason Gunthorpe <jgg@ziepe.ca>
> > Sent: Saturday, December 5, 2026 2:05 AM
> > 
> > On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:
> > 
> > > I didn't follow the attestation part closely, so may need more background
> > > to better understand the open here. I vaguely remember you gave an idea
> > > about returning a ctlv fd in vdev creation, but not sure whether you already
> > > covered all your thoughts there.
> > 
> > Yeah, that's a bit separate
> > 
> > But you can imagine the system as a tunnel,
> >  1) The host gets an attestation FD it reports SPDM information and
> >     the host accepts it
> >  2) The VMM gets an attestation FD and it gives the same SPDM
> >     information and maybe a bit more, scoped to the VDEVICE, not the
> >     physical device. So collection actions on this FD (only) cause
> >     guest visible changes.
> 
> so this is expected to be collected only when the vdevice is unlocked?

I don't think it matters, guest can do collections whenever it likes
after it starts.

> >  3) The guest guest an attestaion FD, and it shows the same
> >     information as #1, in the same way
> 
> I guess the info is closer to #2 instead of #1, as the guest must know
> vdevice-scoped info e.g. the tdi report while #1 is purely spdm...

Yes, the TDI report would also be present.  In theory the host could
see the tdi report too, just nobody will implement that and it seems
useless. The extra things on the #2 FD should not be presented to
guest userspace, which is why I pointed to #1.

> > The attestation FD is reflecting standards based stuff, so it turns
> > out all the vendors have or can align to it, in all three
> > presentations.
> > 
> > Then there are four attestation ops:
> >               Physical                  Guest
> >  prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
> >  start        KEY_EXCHANGE .. FINISH    no change
> 
> 'no change' implies  no-op?

yes
 
> >  get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
> >      	      				TDISP INTERFACE_REPORT
> >  accept       Load IDE Keys             TDISP RUN
> > 
> > and the device trust sequence:
> >  trust=full
> >  bind         pIOMMU to DMA             DMA_ENABLE
> >                                         vIOMMU to DMA
> 
> why is DMA_ENABLE not required on physical when transiting trust
> from none to full?

There is no such thing as DMA_ENABLE on physical. DMA_ENABLE is the
command to the secure monitor to permit T=1 DMA.

physical uses the pIOMMU driver to enforce this.

> btw how does mmio accept fit in above sequence? I can't tell
> whether it's relevant to attestation/trust or free to be done at
> any proper point in tsm driver.

I don't know we had that settled, Ankit had some sketches.. AT some
point along this path we have to validate that the guest understanding
of the device matches the trusted understanding and check the
interface report.

That can be done wherever it is convenient after we do accept.

> > I don't know how the VMM will relay the TDISP locked/run ops right
> > now, but the guest/host side seems to be working out.
> 
> seems relay is all via vendor specific protocol right now, though a new
> discussion just arose on whether to standardize it in another thread.

Yeah, but it seems like AMD has a "forward encrypted RPC" as their
primary protocol, so it is different..

> > This is also convient because the session binding from LOCKED -> RUN,
> > that proves nothing unlocked it, is contained entirely with a single
> > FD under a single cookie, which seems much more robust than what we
> > had with sysfs..
> > 
> 
> btw there is one open (not sure whether it's discussed somewhere). Do you
> expect this LOCKED state recorded in struct pci_dev so other drivers (pci core,
> vfio-pci, etc.) can block certain operations which may change the locked
> device state as defined by tdisp while a device is LOCKED. 

I was not expecting to have to do this? If guest userspace does it
wrong they get to be sad.. The driver trust level is the tool to keep
the device isolated.

I know the host has to do things like revoke the MMIO, but what else?

If the host is buggy and plonks something then falls out of LOCKED/RUN
then host is buggy.. AFAIK nothing happens autonomously so the VMM
would have done it?

Jason
