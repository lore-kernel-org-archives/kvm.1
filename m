Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313676;
	b=Swaz0aI/ydywgml1l5b2PITMdYGsCuXZAo0JXs8na3dcG7V1+95qNOBheRZX2zSC4xxT
	 vSe/oFkR8BphidxX/D2T6+Opc9Gj01CUGw38WfPlrLTxvnGQE5I8/7AK+Ow8/QoaR0YLP
	 kuGHiSs4/Ar255hwVlEA3qU4h6ihO/HYYR4aYOvVogupfYhoPxJhvkz/3DMXGwwjT0ncF
	 UA83nApw0ZdB2KXv1T7oJpPeWsqcEgCI2NO/anLZQAkAkr49TD45wPEIwaka/HkN2WBvy
	 KmRV5YRUom/BmEnmcW+g58sWWy4OZUYyAwnRwcrFKqI42SzWR4w3E02/L35U7bnN9AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
	b=Xj368MlIFyKpdYs4Pe4xLm7J36Eli9cgf1XpItfDtR3QZZQbBmsPGPzPQukheV/SKkkf
	 PnxSRlX6QGd6KcBFms/t+aWJekQq+Pa2R9D7L1q9pKcu+WTp2HxX+Saz5KVlpH+vGfaAx
	 kUsWbxw6AmmYnBMnZmL1pkitr8MhoatNutwRrj8ogNzSr9QKzjyW47+7ZEBcc3es0te6o
	 uHFEDUWdjrFxECIOwPnLv+SoDOPO2qGD/ya78IJN8A/9CXWU9gQvRH0Rw9qpuwu7k4gMd
	 Eb2Rn+giqmeUtTgJSKcYaU/H2WpMJnISBI289vKtjV8xJKSjWOaD0f9YZIw/jvJayyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WNBC8fDM;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A269606A330
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 16:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A269606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WNBC8fDM
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b9c2e78aso4083a34.2
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 08:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796313675; x=1796918475; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
        b=WNBC8fDMWJmgMFJNy8TJQqCL0bQtufNwS4+y/FXVloyPyqjwGgZNG2P4LjeCm5nEKV
         9M3QCyRXy4Dy4Jx1tFX2JmRqffWsYAAtseYiCfKvZrwNUJjtIbhe9HzPTNc+awPNl9+x
         ATWq6QuES7cM1ByWt2W3+RjNMw0yPe2wkml5MX8+pzfe7CGBnTSwJxFhGEOI/jkYOLN4
         bp/wHgyqHXFMxD7NaBl7yKYnSlWI1TzavuT2fK/5N/28UB3EGY3Cs0RJX+2+QL3PT93C
         fhtsrbqrTzjy8PPbTaxl+puiqy+rHKTBHdoDlODdiPmXm9z6zC+dKP0+JzGBb4/FV6qj
         q5IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313675; x=1796918475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3S/zpPUApwbuILIjgQ3aie4s6zd5369trZSHJdkkFws=;
        b=IINxMezwU/s6ksR28g1IFHscaSG+FZTuYgNg7gfMHZGinCAB9O1qk2ulmcUOvdfnp2
         FPCzyCTcnBCCIKPeyuugqrNnGR7WC7A6FlMM8xwfm593fXgpQ0F/FKex41tH0xoMtbID
         yVYuecH2WvsbrE/NORtIGM8ke9MSJAkGoJEeP7H4ResfvMpriNahQvUp/cG1BpAERs7X
         gAD4C87av5IgvkRezZlWfuZTK+K+qoXXXgT2H3lHjd3+WggX/3PWtwA7G97gteFZJ0Fq
         nDdp2xlprN6CnE23yPI8DiaKlc9TTh9z5BSciKzLNgaAVxfq7KhDNEG+OwFGs8iAABC+
         CUtQ==
X-Forwarded-Encrypted: i=1; AL+hErHNn3xntivbb352FqSF3/wT1FunCb+ysOthx0oXvp5oNEZMjN72LKVWjVQv9rYpl+JwMmg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bQ/aHxLCcucqrSKIenSDlmJs+cpLnJ3xIuQlaOXVAoTRvpAl0
	y568i6SgZgQZjQtsLlzF5GioxMt2UiUuOwn4Y0wCrijIslUJAUZ2a86yMqAP54pZfjs=
X-Gm-Gg: AZFdTZcY6suMgJyOxvIiHKIQxQD0KWrTJctOLdCq9Wy2Lhvi7oGvStmu8QRLqDTmckQ
	24wQy7y19Ncn8RHL6oNzMH/jjbRRsbLwQAgzo62G4+bDVQqonge0lJCGtsdVh0NqjlJU974BI0s
	123FCLWdpquHnlRU0V0urK168qmHIYaprGPEZuQiqBg2t1amELHSyFskLC7UFlCdbhpEwXvc8B1
	XE4snX65mBreHAAyCdAfQxQb4IItuD6VUuEL6zvf7HyVky9/34GPh6oinUUr32PFdsIH66VYbgS
	Ao7rEdJLwEv386eo/GEa863haanLrWcv8GoqVraXFD+T4U3ljtx4eKK89Fa4A0cgA4taQWPiXKg
	1VaQ5lzcBnE3SIfPeObFAvnaELeRS53ZwFg0xM0hzzZRqQLtUNq8e2eeaWaBStC22KQLDWyTt9p
	GPu9sSmJWYHEbVT10yjQ3XgYpxW0CThh8N6HrHr3KO/ipPVxtf89badk+sChetZZYa3KoulTCvb
	+ax8PNEAMT/LgxDAkn7gW26cA1YmnuqvzF3NZMgOOM1jVL3+rSD+Co9QOMP0UXjMo3h20VsOShE
	XYsd
X-Received: by 2002:a05:6830:6814:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86315985934mr50025478a34.18.1796313675042;
        Thu, 03 Dec 2026 08:01:15 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm32223863a34.11.2026.12.03.08.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:01:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ9FB-00000006o79-0NqF;
	Thu, 03 Dec 2026 12:01:13 -0400
Date: Thu, 3 Dec 2026 12:01:13 -0400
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
Message-ID: <20261203160113.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Thu, Dec 03, 2026 at 08:25:43AM +0000, Tian, Kevin wrote:
> > From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> > Sent: Thursday, December 3, 2026 4:17 PM
> > 
> > "Tian, Kevin" <kevin.tian@intel.com> writes:
> > 
> > >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > >> Sent: Wednesday, November 25, 2026 4:11 PM
> > >>
> > >> Add IOMMU_VDEVICE_OP to execute operations on a vDEVICE using
> > >> separate
> > >> request and response buffers. Each operation defines its request and
> > >> response formats, with response capacity checked before changing device
> > >> state.
> > >>
> > >> Look up the vDEVICE and check its supported_ops mask before
> > dispatching
> > >> an operation. Reject out-of-range operation numbers before testing the
> > >> corresponding bit. Backends set the mask during vdevice_init().
> > >>
> > >> This patch defines no operations. The default dispatch returns
> > >> -EOPNOTSUPP; later patches can add operations independently.
> > >>
> > >
> > > Given this is a tsm series, it'd be clearer to include related ops definition
> > > (e.g. IOMMU_VDEVICE_OP_SET_TDISP_STATE) in this series instead of
> > > leaving it to be dig out from your cca repo.
> > 
> > 
> > The conclusion was that the required set of operations is still unclear.
> > We initially had multiple operations to read or regenerate different
> > SPDM objects. After switching to an attestation-based interface, the CCA
> > series now has:
> > 
> > enum iommu_vdevice_ops {
> > 	IOMMU_VDEVICE_OP_SET_TDISP_STATE = 0,
> > 	IOMMU_VDEVICE_OP_GET_ATTESTATION_FD = 1,
> > };
> > 
> > This was not included in the series to keep the interface open until the
> > TDX and TIO implementations help finalize the operations list.
> > 
> 
> this series is in-progress so nothing can be considered ready. IMHO
> including it helps understand the overall picture. You can add a note
> that the actual definition is not finalized. 

We need to make a choice if SET_TDISP_STATE is an attestation op or a
viommu op.

Anyone have thoughts on that?

From a guest perspective I am thinking it will be an attestaion op
integrated into the standard SPDM workflow so guest and host have an
identical SPDM uAPI flow to accept a device.

Jason
