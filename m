Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132055;
	b=TI68BCSK4tBwreWiDjvtFLEa18MHLEOttjscCQJC5ctvSVMj9ZLKLRLHIskLZY8G6B1b
	 NYnffkjCLwSd+qJAVrQEjiMaiSkuEVn2GdKOmyQXgB+PYPRLOAUUKiIkx39NxTuvhpRST
	 0KGkV92BUyWTPze/A1pBxUyRCGYg1WCfGM8/G5wAIndTeanRd7wcQzoSoCjkbVQjz5360
	 EolGRJN2aSwOl5LxzBbAq3+uaZaKuoaXcP6dRxH6L82LVMKufVuOakdGd+oNiXPJO0fVb
	 mnsGuWiqObKF3U1SRTsQ40WbpxQQv/Pw2ncoUHjI48HlZyknOqrgNHGUavOWlMVKzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
	b=i2ISKhRV+O/7lOwCf6SYoPeYcJLKtzpyfr7ppuRl8xoNKxQk5i0MraFuvqTL/HAvzECl
	 ECUu7vlbmlGTFPpDXJWAtWH81Bj2RqOc9bRUdyYt5Y5WaJ89oPeLcNwhlZfRjnFszbAa0
	 bcd3FWnxgTT8mmD/oa2znmexU/6oULbAgXMEgMc4YXXMTgjaxji9s7hrIL7cPSroMgGbx
	 cB2HKf8YKSis/ZkNaZ/+7tCn3b4fsKQ7O/Xsc4JOyWMTbFDRyXR08YTiKzPI4Bg2CDcfG
	 rYEGa37q9pY52s8J+jMltf7ILMAi8nDJAABc4kfhR2fiviZ7y9HH3Qv2IUxdOb23GqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XTHPOKHM;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE734606A32D
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE734606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XTHPOKHM
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so101712276d6.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796132054; x=1796736854; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=XTHPOKHMwqUtLyhnz9UTSbISkZu/w3vhuZXdQ2UiUAQIyeEpEWRkby4mdH0xLWKFi/
         j+L0MYL2CgZjzlw+ipRAtkL1+zZiWpnjIR1JTWumw4gAO/gU0aHf9fGQtitIUAzjvcVd
         szEpjIw8reDjDQ6CKwCWEmQRwox6GKi7qefTT6O4tPZ3Wc5jTUYDrSGhxS70MEwONDRu
         26ND8LRnTgwHTuVrUJujAy453517m46z2a6aC9TEU/3TPDLMdtcKIu739qGIzvmUICLj
         9s4oBIb8XVWS2DXJXapTv7JOk8RUUY8U2XzG4ck+uD+ob+fShruI/NiOlBxkXzlNMEui
         xvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132054; x=1796736854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=VR8q1K9TtYk4RhIB1FYIGQkfj5itvbdKwKY7r+lX6c1O5NerspvjCZy+CxG7qONoMp
         v3jO8IXh9/clwrsVqsK6VmY1PC+HVnnye14S2lGItQlmlXa512l77tlsSF3wXo1acMTY
         QtVOVz2rbld67QIwQotqFjE2PedFDgLx6e/bickCev0ijFwNG7q6XCLYTq5fQtEDnQLc
         EPBX8B8MUEf/npMts3lHG2hjBN1pIPicFjQf18xQ3g0z0lBnBUMcF2p88gdhs+h9Qims
         6e3Vm9MZu4Q0agp+w5EwPoYbCtvXT3pSBpEnyqxV7GHPLKCowO1UTPtG8JBzOoBHjl0E
         TSng==
X-Forwarded-Encrypted: i=1; AL+hErHVRDDySjaL/Y5sgFAoY7bNhGWyHixpEBluAijPjDBvN3V9lnLIaboyoJLYpz9AI3iRVI8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Rspthj1rHSTObn6oUBTA1+lwqQJax+aLaLGBLBWLOi4y55M3S
	GnT1StjMIm4Fv5kYRGtrEwGWupXOrVzHJFRdp4HGQRzRLfZ4m/1MGsgO5aDpsSBVaSM=
X-Gm-Gg: AZFdTZdgERL1VPujPq8KmOnyznsTn9e5KjECy5lIVoyzKtcaz/QtYpAkMoXUoGKr0UQ
	GaIHt3EoImgyEuSHnn0oqJEpxE6juM0406f6/d09jxwDkFgssO9rxzRr40EKGNh3IFuRmdgtWRk
	BUxv0rz2NMIUdb63nV/cr/qa0afxFrcgnbOaZcae/h4vUvmm1a0edvKFyEzfFSVkIj4fC/JIfwM
	DmtyBskGYSZ6hZCVh3+Fnzllqe4lk9GoM1Mkd5MazP8Q611stSesd/C9cxlJrMqfrN24unK9HaH
	SbVxhkye5KHCwoe/eje7Fc2yrcJEOBJLmynDSD54TDM4pZxiwHPpWFXAIlMtPxmJoKdReK7xhK+
	1R2czzMoWeqMo84hyeoBJUYSHhklmpy0fY6Qfz8XkgYKH7V7Dsjj+vtvadEXOAcqpgV1ASivVcV
	Rqb8lOjHA0GMjAjXhXYtxcj8dehlDIwKucJheBiZHr1q9UzEdhsuAiZzyQ0c+MhyPXWyS7t3oyr
	n1U6EFu5YBvYOOvecmFxewW/vAuR00P9Wwg7QWzgcETwZc0upgcm5/7pgADXJCC2IFN0UPmP2tA
	oEG8oQ==
X-Received: by 2002:a05:6214:8616:b0:921:1ac1:34e4 with SMTP id 6a1803df08f44-92134aefa1amr694628096d6.27.1796132053820;
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f8c34sm325769616d6.32.2026.12.01.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNzo-00000000ogh-3PxO;
	Tue, 01 Dec 2026 09:34:12 -0400
Date: Tue, 1 Dec 2026 09:34:12 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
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
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev
Subject: Re: [PATCH v1 02/10] coco: tsm: Register the TSM class before device
 drivers
Message-ID: <20261201133412.GF1856591@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-3-aneesh.kumar@kernel.org>
 <20261123152903.GG179082@ziepe.ca>
 <9f92f7ed-5198-45aa-9cef-515ccbf98398@amd.com>
 <20261124170754.GB114530@ziepe.ca>
 <17ee3598-9cc3-45d8-b068-31fafa06268a@amd.com>
 <20261125141722.GB246011@ziepe.ca>
 <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>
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
In-Reply-To: <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>

On Tue, Dec 01, 2026 at 12:45:37PM +1100, Alexey Kardashevskiy wrote:

> PCI_TSM is built in (drivers/pci/tsm.c) and is using the
> drivers/virt/coco/tsm-core.c's exports (in C terms, these are not
> even EXPORT_SYMBOL_GPL) - tsm_get, tsm_trylock_registration.

Yuk. I think this will need a look too :(

Jason
