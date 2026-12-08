Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737240;
	b=faEzz8zvh3F+22815xlm8u6TdSwD6s9btoxlbg5l/5AqfV1ji9UbmXUF9MUNsFkkJzqV
	 dir43YK9L7BqLlU2VMXDipdmJXrW+naW9Hz6YXslTPFd14lR5C74/h7+3giyVsGGvLE/J
	 JY7y32Kyw+PCHIe+yC77G2IoLvM2EmiSYHGdZcqLFdF7YKUudwV9Gm0cwGOYRoC0aaxCv
	 vx0RXJ4kMFaTddsssu2u7kC0+Hsy/WODIEF8XQ4vSC7a319sXmxYoPJozoDAd0epMfw/q
	 shP7Fj5xfJKo6c35gkXerBhvnkCx2R5hPKvxDE04WayOBSfZEWMY+NVhOQqVv1JTakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
	b=ZE8udeoTAGjyu0w0w7AH8p3WMuHOLMcY00BrIOx8U7tksCQox/D23hUx/t1eyma0PBY3
	 nV9H4tFDmfiKHW76GhLiNfNhO+OWcDdgGfx3H+zIYBQr3d47/xUXQ9KkFYxzQyvl+fh3F
	 JeH/lygRA6mwTe0L5KxpKp9eR1gzQn7gXCL6CYRRM5U5dyiaHS/QudpwF8FUMrVJnlIr0
	 l7kkuhBEca6IgLhyvvyB40OuLLERV4qQ/UtdBZ/7LHX3JafEhamOFjLmKQuU8sLkfnTTL
	 dSaLxcu7LlVyeNBLraz3pTeCv6W/w7SSK/LUuHcfg5YOIfIZEE3NOFpdZgL0cc90KLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=g0ObYI+B;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F60606A33E
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F60606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=g0ObYI+B
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9215934a14cso49453716d6.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 05:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796737239; x=1797342039; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
        b=g0ObYI+B1P3O9ygVe8TI4wDo6TMANU3NF3DjsrroAVLbWrqtkMq8OZZqfOrFPyw15k
         JxKU7C78yVJW+42VortQOIWyfVoZcdkPuiatCKjO5k6nKbXvmK0PM5SAMeGbnCl/KHUX
         d9C97THN8/8tsj3p0QAcH2uA4oOFAz52eIeuA8/5HTX1lsZvBdhVw5EbkBUG5I/pgX51
         I8CCdgST+T1gF7JCr+Ay9MG0IT9I2KRA3CwHze9SGNAF8Zhh35GCZB332X6ExL6DDJvN
         cXeYbIPLWCEK/58XzhVO8C3vgnQ3Tm7L3HpCLyRQZOogqUdy5fQn3NMbCuQ24Pizr/A3
         lsOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737239; x=1797342039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
        b=CQEFaGlLBHYnSWp4Sk7jWKyxMW5ejQJHW3i44Vp6ArHRTG6xSZYpgMQItAdYaFZgPm
         +i5UCluhoh0cugSM+rEZS5FTVszFlKjMEjZbJ3HJnWZDQZvMrB+tMdjrmHiAyUWBfxIe
         QdYsUP/Q7GY7iJNbDP241EKWPnpdjbQRVRambzb4UIFEA48GMyw+PCSs197d0s6HzOF6
         9mj3/Y2VoLr2u7OkPSopR1BqwdApEP05wA0+BK9dB/i55dZVMNARdL35zx4IROMbMaDA
         6aZgXYUmpy++Z4+7vYqrewaUMU1fuhPDjguiASgKCSl6imyoXed2Ny0CP/nZmXTsXZ13
         YGBw==
X-Forwarded-Encrypted: i=1; AL+hErHL0KfU+JXDH5cmG1COUKGCM0lI9ZI2xJMXKboPSlc4qrqqbR2oUX+bBpZzDZxOIqpeFIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+egPaXU6DdayIjreol1bR27qrzuQebNF/lEsJYJjKPxfnkqSt
	x3k+n07tBZYIQgbbOvDzsf8sQa/jCw4GOueEROSqVA21Uh2Ut+A/iB8XnwwpSP5FZMWFu7XXlbM
	N6EOF
X-Gm-Gg: AZFdTZdpCNhAM+HT1uxoQaKCwUju6pMJR5Pfdjos55WSPywdU0Yy9rTqdQWJWNuCH22
	Ezk2yCBPMe+G1wXtNKYFfUKlLufxiAZh3k4+JLm3ME6oER2OJQmI5YftOtGlHPzKWkRbXAY2Uu/
	hHsmZWGrP2N195guo7dmE+7UaZ6/JaPtUR0h2RhsEV47l1fPZLWpiMJimMan5qQz+mVJumh5tfd
	k+/z8RkAr+0mvbROOQtsfHdUsq3GOrPfkE/T2RfgnQrzjBmq0NfoPQgqZZxBas2GKNhfXXG3CKi
	6HYeryttjV7J7TmNf1YnpzFTJx5Flh6m25VncilYzmycn+WGvvs0ylSqhVfOZox0rlaFdfLPo9m
	X/7kXI/HFmW4AHLrOzavgC8HunxmF6tA4x7JfJHZJEKYpGxKsl9sn6MlQulb+CAWd/zEQC6GOLh
	0t2bCObZpZWRORfim4MwDDeYYJZpJhSJk+8+fZisAO+S4+K/QHW5w7D7ZTdQMxVPufI7gDfaVzq
	pcsmuuVfNadEVCE1dq6aAUhgA9oa+BfXNNkX/Fabj5N7wDe5AKQTNjjQYUcOayGyiGhCEev0xRH
	hj7/HcD6Sby7ccujiEyjni2G1UPnbhb+lj3+2XzNDG1OE+lK2XHGLt6QnVXz8vPqfaVxxIsxKGa
	x+UTu6nDV
X-Received: by 2002:a05:6214:d02:b0:920:fd27:87df with SMTP id 6a1803df08f44-921e2686807mr209555076d6.48.1796737238742;
        Tue, 08 Dec 2026 05:40:38 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e28c5sm113630056d6.1.2026.12.08.05.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:40:38 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavQr-00000003QYU-1xqe;
	Tue, 08 Dec 2026 09:40:37 -0400
Date: Tue, 8 Dec 2026 09:40:37 -0400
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
Message-ID: <20261208134037.GW1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 12:26:35PM +0000, Reshetova, Elena wrote:
> > The FW fix is trivial, just provide a bit to not update the digests
> > that the host can use.
> 
> I am looking at this now for TDX, but while such change is indeed trivial
> to add, I am wondering what value it provides.

It is to allow the hypervisor to audit the device state

> It certainly does not help against misbehaving VMM.

Right, it isn't the point.

> For well-behaving VMM, we can just implement simple policy that
> any measurement retrieval prior to the first locked TDI is never
> reflected in guest measurements digests. 

It really has nothing to do with the VMM.

Linux will offer two interfaces on the hypervisor:
  /dev/attestationX (for host)
  /dev/iommufd -> TSM -> attestation FD (for VMM)

The first one must NEVER change a running VM state. Ever. It is not
used by the VMM, it is not linked to a vdevice.

The second one is not allowed to change the host state, it is only for
the VMM to use to relay GET_MEASUREMENTS and INTERFACE_REPORT to the
guest.

The attestation driver has to implement these two restricted
behaviors.

> Or do you have a usecase when host/VMM (not guest) needs to collect
> fresh measurements after host accept? Before host accept the use
> case is clear to me, host wants to see device measurement before
> accepting it to the host TCB.  But once this is done, rest is
> governed by TDSIP and device interaction, no?

I don't have a concrete one, but I've heard enough people talking that
they want to continuously audit the system state I would not be
surprised that someone wishes to poll on /dev/attestationX from time
to time just to audit things.

But, the main issue is the above API split. Either you make
/dev/attestationX properly independent from the VM, or you disable its
functions when a VM starts to prevent corruption. You have to pick one
or the other.

Given the triviality, I think everyone should do the first option so
we have nice sensible APIs.

Jason
