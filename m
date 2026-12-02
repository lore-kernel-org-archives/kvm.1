Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226941;
	b=hw+wmRA+bTI4OU85gFU+Yyt+M2dDA2n8thk9ARZCGF5iMNDV+rHjJ7X+vSs1UHhZ9w8N
	 y9SaIj2IWZQgUQjFIlDJrSvDPrtrgko3A1YC8PJe+e7fwI3aapHMiA4TQDMODTJ7gnYRR
	 L57orwqSvlbWsCZSPK4K8eJVRvIfLMMV+TRGHnNJuw1Bvh3Bu3Wgp+vk5+K24CUnsw95B
	 OH8RYXV9IFj7QyJtZ+Sou9Le2YbHhj2B/pk3vtMIgxCPLB9zIbOLdv1IV7w+ncgbaxXb5
	 izVaeU48OzqsJpu32wFZO1SzSB+6bO6cxQCVjSZ66lSJokY0CH9zUZJf5u0PlwICVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
	b=aFWmAQMamqdGm712LPOkYS1WzFtEDm/df9rG1ap9IjLA67Vp49YgAg5h9FwE1polXFF1
	 Ofw5OniZ1JP9gdNVrLiwE04qJMkgk1vafl7ZhA8uLWb29xac68vIPFxC/+JOki2iWviYZ
	 5D08azkkBE4Dx34g2YKoCZpGta3BxQd18oVlNIlvjt3vIEQ6r7v5lFruhk+Bvg7xJXV9y
	 wQVMqy4NyI+S8np/Tc7FwnxqTrPnC4mxMee1lOACjPn4nZG+INOQmq1DOjZni3OII1/z2
	 efjqvFhjcvkUvHaKBrcrr3meivEgLOP0wcCUM/h8pE+L12bmoNGwQKJzO+ajqiLxCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=R9oRAkBP;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F52606A325
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 15:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F52606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=R9oRAkBP
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9212a5a66f8so106732316d6.2
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796226940; x=1796831740; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=R9oRAkBPv/ZCVrWQWQM7mYEphdg5Vos4jrw/s9O3JhUV3u6e6MqKqlwgGSoUBe80It
         P8CagnWbOp8LwpI3F1+K8l75tTgshIVjZTqXK7AbxUK6Tlgi/Nedn6hM4Zv02/b6LC1E
         rZIyQRpPh6CpnupqNilnHe70c4twF6GkecY4uXPcbtPS+g6/JXg6she7gjqTAy3RqSWT
         9MIqatc7OFKFgSOqzHmcRPQktKVeu6bXuLTSlQRutyXLNsXXOW3yZrW8PP38mzNqSI8s
         xDO9XXfK6STDlu0i5Hj/8z+S51gdNBVVQD6+2bkh2DvXTE6pFyrJ/JuaUGuSmxghJtry
         /0Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226940; x=1796831740;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=qq1eTlxtLZVrYEQtKW/2tIpU6ywyF+JZfSGqh+rfS5ryZFib7YzE+BW5lSNyWzuwhz
         v6OU8BsqH56ONsB0C9diZmTP/nQoBOIRSomDv7epjRIeTLjXYgeqR9KApoeqlX5Utfwm
         DCWwYO0Spfld8SN9POlH/F+z0YSQHfVgwWj7HUKZkcNBTY4EuF0wed3PHsv7hiaDBY5K
         ynjwyc+M7N5OiJpReAUFP3cFwcztB6KzDEi4dxteMu67XZUqIpEfiY98Z7qrMJgxQ3W0
         dFEsWoyoNxH8xB+Q21MzrXp4qV/370kg9RcnTXTxn5PuU97X67xfaOp8wfKhlDjWmoN4
         tl5Q==
X-Forwarded-Encrypted: i=1; AL+hErFJWU+uGHZTwJK7wZctv6EZ/dfNCe3HzPa1ZOLmDU4trQ7W0xj/nnaD8/OUXwOf2c77TK8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OOWFhfkPXAjAdrVejqLOkibQBj/HtQEZpRxp+ybqNRn4OKBgX
	3F9LL4zPxJmmm9qmy/DkYvXlpOYN6ApQGAa3mWdlS2PX6Y0tlet5YRNMQPr3dNjg1Zo=
X-Gm-Gg: AZFdTZfqFQ3XrLT+xmdRdGpWnvG4l0zQqtC/qFHArdL673pPfF+PY9Izg7UOu1Sf7nk
	s68gqVtHHWJPt98VknYbFEugv6O/t4aIvuWSlclqa8xDrgohv5WpyY5x+mh9mj7Q+Z8bJSfF53f
	bUGtYhgWgE1izRR772tRv2FvP4SYGcmQA85bBV320I7WdTJ2iSQ06CePHxPffztK3KhZufanL2W
	VPRFFJSxdkM80B71pInS0WbEt327m/RsjTxRBZNLz6gzxncSe+3OPtakO18klMeZVBGn6ukfygU
	NujfnkyZnZJWG6jA31aov7mNqIGqUaaztIOHUh2K7W5l/VrirwQnY0R2odI3cnbF8TiGfh4zZaH
	8IADtEdVrLOUa+9M4+j+lURduyTwYp8ZrVc7hkpavW+GBAJ3TrMonLyErWNJonqGYHnVlqBjBOt
	TYX1Q6tlecWo1sDSKPxs7Hu9eNZ+PP4P6o7MDJEFSbyMZAzK5C1H/QsyrXpsvQb9Ozte7wCSPD3
	wFPoPv8szT4gkgG4BC0owArU7d/twDn4aEf4PUI4STvN9qhKrXOcxd+vF/m8a1b1NL4VJOVuqf5
	kG3H
X-Received: by 2002:a05:6214:3216:b0:921:1042:c47b with SMTP id 6a1803df08f44-9213496c230mr827666736d6.1.1796226939986;
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b456csm358415596d6.13.2026.12.02.07.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYmgE-00000003wPA-4BIW;
	Wed, 02 Dec 2026 11:55:39 -0400
Date: Wed, 2 Dec 2026 11:55:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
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
	kvm@vger.kernel.org, patches@lists.linux.dev,
	Dan Williams <dan.j.williams@intel.com>
Subject: Re: [PATCH v1 01/10] PCI/TSM: Report active IDE streams per host
 bridge
Message-ID: <20261202155538.GB919023@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-2-aneesh.kumar@kernel.org>
 <f377271d-353f-4c8e-94d5-98159a66ab28@amd.com>
 <20261124024842.GB9566@ziepe.ca>
 <yq5azeux9xxm.fsf@kernel.org>
 <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>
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
In-Reply-To: <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>

On Wed, Dec 02, 2026 at 04:39:54PM +1100, Alexey Kardashevskiy wrote:
> should be enough to get the picture of streams. I have a silly script for that:
> 
> https://github.com/AMDESE/linux-kvm/commit/d2f2e4780b427222003c9b6d4ec2772a53bef87e
> 
> So the sysfs is cure but not necessary and I'd think ctlv will
> report some of that at some point later on. Thanks,

Streams are a complicated thing overall, I don't know exactly what we
will do eventually.

A chardev thing to manage them is a possibility I guess, but I don't
have a good idea what it would look like right now.

Lets get through the basic spdm flows before we tackle more :(

Jason
