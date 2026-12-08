Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736855;
	b=QqreW9r0bYw+BL5YlEBVY+ufOniAZCEPhZm5dg+ZieeckF4N3wuWDyMzsu9EubjbTEHI
	 zlNpf6yeDY7vsKnT0t5ynpqDly6qjboYx8l6mLFpz5W5WN5GjegzGOdTsrWUo2ryzv5eK
	 D6KNzycWkUldtP5sepZ7+bNd9ibxRGk2Ok98Pnwoh0Z2iMFGhTIjQGqnX2oTgxIEoXiAc
	 AjhsGeDkdpiUoeg83/zBSFACFsetuVukqgBrROzy9qD2hQogWUVuiOeuVsrf5xOIabWwP
	 ayU32tU0WJJ+Vznau6XiclSsVA/fwzM7YfaPXrjVx2OW5V3HgtdMtBpf3WH9enjGN8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
	b=kChJJ04EB8tcawMNxgPN5yyRGLDgjI4i53L6/VRDrjPosUczQ5aDURCqqch8rBwiYqHX
	 o5MCANGrAe5kPANREqKpHd9REsy57GNYArnFhu6K9s0AfuhZ9/L+rx4jLAghob3vHZVmB
	 w+37004bv/4tLaDI/09/8GB1+cFqLnQ0+MiJVfGDFQaE4GaSoN17qDIkVO3A6e6cESc3f
	 bHZZZUutcZffULz6N0u+gxnH8pj/e3hSHfj3UeYOs/90COAfWCyTK8QDykQQDGrPHCcaY
	 npocWV1Q+1frjizIkA27SNWv4qc07MQ96zGKi7NuDBX6sQGaDvsP96FFZL+P4Sf2N5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLUQnt0l;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD06606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD06606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLUQnt0l
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f2f2edb19so440291085a.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736854; x=1797341654; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=pLUQnt0lIs26UAXqHv3b36hLcC8no6FH/2Lh0c0MR1nCG81nMKH20QptGDiIsxbJT9
         ZMJCcJYE/HG7CX+sQ6YRAyThvhRODs7o6h+VOycgPPwLxylcSZLZc+pCB2CTzf8Allun
         qV6KtlGdguP6Yo9gn7LMdv/Zg/50sgyqPwd3cNjkcPcZq7Wzlsf585Fv/Ahtn27pNrx8
         ffzYce/7/wocq/rYHrsoTgp/Vx5hD0SEt/zKfLmEnekxak1WUUL8HfXLb+eNlbeUc110
         w2LMCCH4tNic3+Q+fYIH9iHnaN+eIEiMUzNEdWPQ4qZX98FTMM/m8TLg6DDAO/srpjNh
         ZMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736854; x=1797341654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=E2rjD1lqDOVhr5dvScuAa16NVs5xfSmzy3/eUk4VARmptymwHmURqVjUZs6FVPtf5m
         7rtZeChaJodk3f5vfOUy2NLr2GuMzCrfLgqRvBSQL2CkPHUrpYFQtOPtk2MTBot2ilZA
         82OQK56HSkhWR2mW1KvH7iCsBPGpsyQdYZWjgVh7cQyJ4GL28rUGXgkeOp578s8H7SuD
         MxjSJpEv012T+TiqH2LAL6PQFB+bx1/kcYOkK39uBIlXYH4SjBM/tnlxE0Gvmbz7BFVl
         zXioQou3HeeOYe9ZBloSo1cVBmKv3WZAi64FPP6b+4thnCuvniQ3BMhjSAGB7JnTMT0r
         wVrQ==
X-Forwarded-Encrypted: i=1; AL+hErEW9PD/9FbZcG2nciWDOHZ5rU+kSTZC5LEbqhEl+BKwiqQkCKRe3Zw8bshS+KULmKMANzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Zo/moCBfookeWN2JF9eug1BirNPIft9NL6NSaa+BjZBn0O0Wx
	75QBduAOR6mSaGIj3qWrMH5nhLMf8O1t/+jy7vaGjsyq9jAc/Xz/AExgvYCESUQphUs=
X-Gm-Gg: AZFdTZfydgWeRzmwTS3NzpPldpuMT9XTb/DJSDz8V311r+6blUwyfgI8pGL45QIvvlc
	Vc0yS/WOMP21spNUJKeKatTKj+SkWHLug2XV7bTaF5tWKmiRGNw58eFcXYkh/ZL9Ys/hEeTPyF4
	AMLdxPQyBP4Ic3NxeKJt2YiPyN0qUQDogcZfWVg0y28O6fSqP7JgGBC4O5dOe+YFiQs4sqWh48V
	+0vfqIFETomcXqQaOiRzMo+v/LeAfanmlkYSv6VEDNMk4/vh5In1Hdxp9zOILBVcCZ9V27GgkPh
	HPhX0pVtINRN8MviN9b1m5gKHbImXVUYVBaxSkZNwNGYlz0gdQlgqENesRNQ2Tkv2kak8YgEPiQ
	CDc3Azwk4l2uJrqUTwsVezW7lyJyRWyy3nii0XYYJAzEKnXPmG3lI/cf55NBZKEW/VoTP97kneN
	Qt4T8ZOv5uh/G0nf7RIpq+VgZ+9lTShHPpHbsw3SQy9NYPVgpBp2AjDezK5ZCZWhVgi1en5LcmF
	G6X9R9zXi0E/NDO37LiFHBy+gSTB8Xd24wO/Z120tbPjcMetOcBChP0KnkajIFkQuYX8+NWyHJw
	cRJ90yQ+5WUQULevE7Zxnleh/BMgvrAKs1zjSnzE63zhYk6Y7ToXKa0yoAPlhVouaCTx7t7fvkE
	GSRHnnoGb
X-Received: by 2002:a05:620a:f06:b0:94a:96e:82c with SMTP id af79cd13be357-94a8267ffe7mr2137886385a.6.1796736853656;
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f517550sm1181685585a.39.2026.12.08.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavKe-00000003Pjp-2KVy;
	Tue, 08 Dec 2026 09:34:12 -0400
Date: Tue, 8 Dec 2026 09:34:12 -0400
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
Message-ID: <20261208133412.GV1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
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
In-Reply-To: <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>

On Tue, Dec 08, 2026 at 01:52:02PM +1100, Alexey Kardashevskiy wrote:
> > AMD has two messages to transfer the information.
> > 
> > The decrypted 'guest to host' operation to read the interface report
> > bytes itself.
> 
> Right. Which the host handles by asking the psp for the blob.
> 
> > The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
> > MEAS_DIGEST, INTERFACE_REPORT_DIGEST
> > 
> > You cannot allow any host operation under /dev/attestationX to modify
> > the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
> > has.>
> > Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
> > is no locking way to fix this.
> 
> It is multiple guests talking to the PSP with their own measurements
> nonces => multiple vdevices => the HV will have to do some
> locking. And if it does so, then it can lock itself out of
> get_measurements if a guest request is in flight.

It is not multiple devices, nor is it locking "in flight" it is you
cannot disturb the VM's context from the host.

The host cannot fetch measurements while a VM is running if that fetch
will cause the VM state to be mutated. Very simple statement.

Jason
