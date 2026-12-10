Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908872;
	b=PHMD5d2BB+5tQN1MrpnHX+QjOW+LV0fMgXP1QpYymWdPxGy3FZF93Qx9smeU26YaNvR7
	 jVTSgMtLaOl2hiz9irXH6HmmkmfM5O5bLx157mJPtO5JQKPXA6/3vpphLlSjyXsdZ3dKv
	 O3G5yrR/rnmiCkH3Ek1Bfa5W03xaa3fXzeAfuxp7lUIlY3euF9o0byxvYu8vfiRLxQY5j
	 jPipjm9ya5YXbhe0N/gQ3Xf3baAi3wTfTedIkzy58iiabrhNhG91OOuWemigLccxJJXYr
	 ILvrkgkmHBNhmNTP6iDS3ZCXTcYErY7BC3S30Fp+zDK8NRxpcUVUiuAUl0hmbTlekVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
	b=Qp0FId1h+SrFWhnNASzPr4gygj5zo73Zxqa0QfXe9EQ1ELKb6hCcw/93y1uN4D/cbyi0
	 miKmUSPZjJfrENoM3IRdUI2mLcI7lnTkTb3bWZIGQULoSm9Z+qmBYSLKBauNHBfErw6Cs
	 EGwONk9rOLMHkgj60aSd2s7LUpTnKI6MiGUih4JVbci/GY0JIhyO/Y1MuEaIytspvnzCg
	 dRS2RGw5K+BHECESgXdXrAD8KoYuiUbiE+Tu39dIt+2nAgfoMOJTFeK7bGMAhMc+sRF/z
	 86xINAs1mvx3a57Iqm9dh+jsP7YzY7A8Ajh0KjjpWlx0IKEYda5wGdEKUPlIjXtQRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AUh7kLWw;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D827606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 13:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D827606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AUh7kLWw
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921e822b7f1so27145786d6.3
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 05:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796908870; x=1797513670; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
        b=AUh7kLWwi4054TtT587Vnsj0fa+2Xdg/w6auOBlZmkxAYeSgLysOb2NuJpllaI7yO6
         vLYQVjfxyKGv1CPbC1Cd5EcEneP1gY4WYGiDAK/v4C/vpzEDZy7juwg0zbdoWNF9vgoR
         iqh4Y3V34ThVSsNscndaY2E7fCLnAV1psO6kK/cpSAvUWwiJwZKsofN7kd6JPVqCsm7B
         St+t/Nj14oNA9oQAHyUqcWTuK0ds1NtL3pYK43pUBYxfwD5P3Sj3yTXEkpkPoTPlAWoR
         xm/ds8xDzGD3f21ZVDUj17HkptQCsTJAixmwghQ17ssbPRYOdDQaiCFweJ76kET5TnAh
         Hcew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908870; x=1797513670;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
        b=G6+yx1RfKzpXLdj5o1LeuYw3SkeCRMuZRt1wPsa+wcBiyruwESaTJd6nv9IT9sA3I8
         kMCd8PCNcSdLmJ/nEV7wGqmBugdjrxy+mVN624tDl34yWCltE5dBvNVzGHW+LPydoskN
         C0OUvnWYZGcU27xwY2IoNDCLyhXM/BPKvPOnfAVQ1Z2DTv7ztl9WLfhFPFpXKbI9qX+/
         cxt5cXzC+hrKC726v/HlV+UHUVLWTzknwyM4ig6WNpvnWLaeuc8O1yIU6Ce5zy4EU5YI
         pn/OmNG6ARqqHp6CEsqdkpZYLfSysDzsxC3dTwC3WYRYxWFlVteWoQLOusToTMwJG9Fy
         bnAw==
X-Forwarded-Encrypted: i=1; AL+hErEgvASTautm/uW79Un2yN/0S8gh2ctkb6UBFANzzf35TF21Hc8HSBxXt239oZ0lNQJObw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq8v8LWNvQQRtiu4V4LYnE52Dx8vEfoPY4QqW4DvKKa59pQ+CA
	Y2/9l2VEAUR+vGZZAYVCSgO7VitYeIsCPxlcJeO39u4oHDBOP6jW6r7JmQEWcYyIjlU=
X-Gm-Gg: AZFdTZcF8Iupl0II1psAXeG5cT3Sc9w/uSm7fq+RSYhc1P7DdfVPLN46iqpC+jyxn/B
	r80mtTi1+yDspPbW4sM3kDayziB+La7hhci3ZCEEfDZ6Ecso3smF34PoJig+m+tuv89VEibxpC7
	26R9deBBpx//FbfYwQXqxGDckkifhkKr/Pu58CW3PYNiFUzxKti377E5qcOWMDrAMPPr5ixklwz
	DYlS9mLv2uVmZ0LtnstuJw4pXGvvNeP+6RswJEbs2iHszR5eIW7i3gW4EZGjcJI+a/uNzN8Y+EJ
	awaZkiRkxfGNz589swcJ473/eY6YHIM99fFIw5vcN36HFfl17yk3059oy4AxUdDbh85FagdONM3
	P5Nr2mnAiMG3meEcUECDRYP08b9E8+LjJEgKK+RoPIMimCQO23KTfXXkjLGi6Vv9WCI+BzsQt95
	gZlqXTCs6oi7x5LLqZdlSH2e8TEBnM12fNXkARD1WVMgsAQ4SQEk7/wwnXGw3ifzAR+K+lnz22V
	er4BW+AD7y5sh8r8mGc5RG9NZD2CLNkBjoLjhXZwn2cKBOdWYr8XGgPxPv6gH69S+2lDGZmxhva
	tf1j+1WnBPxKIuA+KMxQsma2WUe7Mm4uWyjGvD/IwdRFirDyVcIYnMxP2mPfBF8h0MDCMWk5KDK
	Si+MtT4Mh0g==
X-Received: by 2002:a05:6214:29ee:b0:921:5fda:931c with SMTP id 6a1803df08f44-923c36f6be2mr93987966d6.33.1796908870308;
        Thu, 10 Dec 2026 05:21:10 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c316d295sm41805466d6.28.2026.12.10.05.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:21:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbe57-00000009xii-01y7;
	Thu, 10 Dec 2026 09:21:09 -0400
Date: Thu, 10 Dec 2026 09:21:08 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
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
Message-ID: <20261210132108.GB1855835@ziepe.ca>
References: <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>

On Thu, Dec 10, 2026 at 12:49:26PM +0000, Reshetova, Elena wrote:
> Next, when host invokes TDX module to do measurement fetch
> on behalf of guest (and passes the guest nonce also), TDX Module
> based on earlier recorded information can determine who asked
> for this measurement request (given that nonce should be random
> and bit enough collisions are improbable) and would know that
> this this guest above and update digest respectively 
> once it gets measurements.  Having host indicating his own measurement
> with some input bit helps here also just to save time for TDX
> module search, but it is no longer required. 

Please don't rely on comparing nonces, nothing should rely on matching
random numbers when we have definitive knowledge available. Just use a
bit.

I still don't think there is value in this complexity. The hypervisor
can still trigger async collections since it sees the plaintext nonce
and that is the main issue..

> Yes, digest storage per function is what I meant when saying we need
> to store digest per TDI. Our minimal unit of the control is TDI
> in FW, so this will have its TDSIP report digest and its measurement digest. 
> The fact that all measurement requests are handled in practice
> by device PF is separate, but guest requests measurements in the
> context of a TDI, not PF/physical device (which it doesn’t even see). 

It is normal to assign a PF to a guest. Make sure you support it :)

> > It is OK, but again see above about "tsm provided nonce". If you
> > expect a collection to happen before the vdevice is created then you
> > can't store it on the vdevice.
> 
> Yes, but this collection will be done only by the host right, not guest? 
> For host collections we will store it on our analogy of the pdevice. 

With TSM provided nonce, I think the idea is the host triggers a
collection, the TSM stores the digests, a vdevice is created, VM
started, guest observes the digests from the original host collection.

IDK for sure.

Jason
