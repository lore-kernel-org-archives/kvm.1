Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822323;
	b=4nBGU2dMC2KWVkxhZ14XLEOrw1G2VRBVlleyurHyDtnBDSLuaFlTA6XktYd9dPvDbYcm
	 dj1D6ohPI5jesWATdFlfp0F6tWwayGWzhMeaK4Jol+oUxwUclkIaZ6Ulf+I2w++Ogy1kC
	 0aUeQprVosElwbE1uMz9FbSB8HFgBCuT1ooQlqwbjKzq7fvaNWVLq26g9SEpD3gt5HCp7
	 ohlDokivzLWVtxXOFp1C94V0xwfWWxuk9L+fglJsH2p5jmDFp7XD8Ih7+15mTsYb4Aicy
	 hj7VrA45hxJyFn+bO60au15moowytrh+nGBP193GbfdIU6tILhsFa8lH6w6/WW+qRtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rb8UILeh1b0MBajY9wSvk0e33PsUbJjVvIFuS5+ZYF4=;
	b=uZ9TCh1Ih3PctawNfYmbdwQ/s3dM558EyaeqfkzvIA/sPW6+h4zY7UIenHHcpWlBIZOW
	 9LUpn7Sg+3MEgFzW/FijUFPLqgEcCVJqgnhpDhxk/c325quyuKzUXlubmOpPyRf//TJ3h
	 iX2ep6kqSPcgMs/dpANXRIAuqOCFrxrx/2BEY2O8ibbUeI5XShmBMpHeojn5aKkqzMIXf
	 Mt2t8piTpXiNEePevzpVFn+V7eE0tFX7twNWjlaKzGQSR9Vr7paymplTzWTA2fuICSdmH
	 XneeqS0LiPj7MzVfWRN6hc+NXrsss2UG+hT354f/N4Z292zuoezTSZ9blYeUq9CCxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=mj5H1Hrb;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38B0606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 13:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=mj5H1Hrb
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55ade1de0b4so8671081cf.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 05:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796822322; x=1797427122; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rb8UILeh1b0MBajY9wSvk0e33PsUbJjVvIFuS5+ZYF4=;
        b=mj5H1Hrb1HWyLlJ5aZsiuVyu2+14RUrEkve1OpbfN21rg/h6xqEZhoOqInQRLUUkj9
         7NOWufBQIkvvdEDuYwssdPDH8jKTWyFsmyDSVyTA9eLUa6L6Ti/yfQczAogI4gxFZ1M4
         iVwVpGwcNt61ctlpOQWQ4n8qFmBVpw9CQovBSpXzRJO5c/RGjThTdBrHKkEgi4nwnlLB
         XpbKO722HP8dnBLoIgX7qbCQ8kaDYsqJMRJLhEYz0kNaF66RwVk1ZoWZArBZWCG3rKxQ
         vza5TrejxSe2glopgjxiq73pxRfmZ1MYptNvQPVLrhpjQrZDwRBjIJ1m39sc9pVa784D
         rg1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822322; x=1797427122;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rb8UILeh1b0MBajY9wSvk0e33PsUbJjVvIFuS5+ZYF4=;
        b=umlFmU2FkW9mAd2cBU2srTciWD9YdbF0l+jyLu5vgO0qtr20Dmc52iTdsgD2Wb5UD/
         8hjT8zh7/OT10rc3h+SVO6MHevHpGQjE5OdpP0NGrkvEuc4E1yGdjp6MYQL87LwwaiCg
         pl+I4amdxzmUx06khjoO0bNj2VLT2wmyfXjXvcMwG0DrxHfgN2+tp1yOxgLWjO7jqqo9
         NVqTovCriHr+zCNcIMRqU9ncUz7nk5Vbtlv9N9PIDgDTpQ1iXGezVnydLSN76YA9cUPW
         bpV1roIcNTqhSysa5Q2v6YGeUlaxvQA1lOnG0CH31bNA8zQ/hT5eAE+yN4fWBJ/qvBGL
         s8XQ==
X-Forwarded-Encrypted: i=1; AL+hErHTyaqCz14yUeC7gfzaAZfkPT/wfkWYAn9yK+++nhLeHxsPQ4X864ZmYhpMh/v9TxvwbGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+QLdbQ9S4G6dur+sAyJAwqIi2ItDJr5OpCeGf0REQa0Djd0i4
	Ep63bZdtyn4d4PmQcTHoatKlkUgcWF+LDjC2a5XlkHm/DMd+K3pZAzJl23bwWWsPlcQ=
X-Gm-Gg: AZFdTZdekKpu+cTct103vDf7lOTYWpfgGd9n4/lUWhhGCevkJXlehOYtzkP7pTiAIPL
	YaqdSX0QwqeDWpZ0fdEwamYBbyNWKJlZ+grqEszeHT2o3mPxai1FTzwlaenbiosTMQuECwEIJBg
	Ay4Wwg1zGyx5rCRR25Ye0moe3fYdssX7oBgdoksv10wWMsQnby5k56Bo+3T2/2ik1iwN7RC1S+G
	jMBsDDK6ovnxxwATzMngieJWSr7NvnlPiAR4wYahlh+J6MrS2FH3aKE6BT1lOJrbuESZTOuzEFJ
	UDS3R585nmLG2BnS6r1YCncEAdsH3dnTvLiU1OYcXbcrDU5Al+HCxWGq9dd0n02724C4aEopFfd
	0RKwtOopESkE7ZcmquQ6O4a+UN5SqoPvpdxpcUAbIxUneHy/I3lUc9wC2YHi6HepcZzmDTIAcY4
	XRnm44bptk/CcU1hKBUyt8/ytoih9Gt+UoLWVGAC1HTITw0lWDzyeAwyYsjAzEMv2hft0ffbwxl
	ADA5xk2k/2xOCxjxFRdoi33cACfycGEBv43/gx8fm6P7alGRqUSO0hyaczj84ifYpMvm4FOnUhG
	j+woG39uIPnhmFO6Skk8a7ofI7W7OiqsfnTZ/d7UA0ZYKTUHzichKauQOhTDs6f7qvVJ7mSfjx+
	d1QDKu2kD9ePBiE9f4pTPGNiKGrgnew==
X-Received: by 2002:a05:622a:1ba8:b0:535:a5fc:3b53 with SMTP id d75a77b69052e-55e7da69de7mr33750231cf.63.1796822321786;
        Wed, 09 Dec 2026 05:18:41 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c230ea4sm21376181cf.2.2026.12.09.05.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:18:40 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbHZA-00000006sxT-0HI2;
	Wed, 09 Dec 2026 09:18:40 -0400
Date: Wed, 9 Dec 2026 09:18:40 -0400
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
Message-ID: <20261209131840.GC1074888@ziepe.ca>
References: <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 10:57:36AM +0000, Reshetova, Elena wrote:
> 
> > On Tue, Dec 08, 2026 at 03:14:43PM +0000, Reshetova, Elena wrote:
> > 
> > > Guest can indicate to TSM directly when it requests a measurement
> > > collection, i.e. for example by inputting a nonce per TDI, aka
> > > TDG.TDI.WR.
> > >
> > > Again, I think we are in agreement on what should happen and what
> > > properties it should have. I just dont want to rely on host/KVM to
> > > orchestrate this and complicate that part of code.
> > 
> > I'm not really understanding this flow.
> 
> I will share complete flows a bit later when I got them settled internally. 
> 
> > 
> > At the end of the day the host needs *two* different ways to trigger
> > collection.
> 
> Yes, host will have a way to trigger collection for itself and on behalf 
> of a guest. And these will be independent collections not affecting
> state of each other. 
> 
> There are two main options to do this:
> 
> 1. Require host to indicate to TSM what this particular collection is for
> (host or guest) and potentially for what guest VM. 
> Based on this info, TSM knows what digest to refresh, etc. 
> 
> 2. Do not require host to indicate this. Assume any collection is
> for the host unless there is a secure indicator that it is from a
> guest. Guest can provide this indication to TSM securely.
> 
> I am saying I am trying to do option 2 here. 

I don't know how you can build a "Secure indicator". :(

> There is also interesting angle here wrt to guest collection (Alexey
> also captured it in his last email). Guests can ask for measurements
> any time with guest provided nonces and should get from TSM a digest
> covering it. Now TSM has two options:
> 
> 1. Provide measurements per device
> (what Alexey explained happens for AMD)
> A digest is kept per device, so any subsequent measurement collection
> from any guest on this device will update a digest.
> So, digest reflects latest measurement done on this device by any guest.
> This option is simpler to implement on FW, but would require some
> orchestration to ensure that guests dont DoS each other on this
> intentionally or unintentionally.

??

The storage of the guest digest must be 1:1 with a guest vdevice. That
is not optional. Just like we can't have hosts corrupt digests for
guests, you can't have guests corrupt digests for other guests.

I would expect that every guest vdevice is 1:1 with a host pdevice,
why wouldn't that be true?

If you are thinking SRIOV, then even the TDISP interface report is
unique per-VF and cannot be digested into a single PF pdevice. Let
alone the per-VF SPDM option.

I think you broadly have two choices, you create a unique pdevice for
every function, including VFS, then these are 1:1 to the
vdevice. Where the digest is stored doesn't matter

Or you create pdevices only for SPDM responders, ie PFs and VFs
implementing DOE, and then vdevices are N:1 sometimes. In this case
you must store it on the vdevice. However, N:1 seems problematic for
the "tsm provided nonce" option, you pretty much need digest storage
per function to implement that.

> 2. Provide measurements per TDI
> (this is where I am currently looking/investigating)
> A digest in this case would be kept per TDI, allowing
> different guests request independently and concurrently
> device measurements. Digest in this case reflects latest
> measurements on this device requested for a particular guest.
> This option is harder to implement on FW, but it feels it
> puts less restriction on SW layer above since we dont have
> to worry about different guests requesting measurements
> at the same time.

It is OK, but again see above about "tsm provided nonce". If you
expect a collection to happen before the vdevice is created then you
can't store it on the vdevice.

I still haven't got a complete explanation for what that customer
wants out of "tsm provided nonce" so IDK.

Jason
