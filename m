Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909926;
	b=PLN4+7QGxOedc+ixitQTyETQQK4HaoxFgLLoiLedro+N7HM4ClqwSPqMXR00CgZhZnvu
	 5k7oxCs79hNos/YUIBGT/7fjFnH9rMurcdLBVT729zPEe4K5RWpUHpmn084DZgii+jxZF
	 gmtY1FWGgnwFesqyQk7KcgWPnMQy/2uxFrathRql5K7TYNPSkeE23W616znkLW1fFuggq
	 ObAZBsD+BXsKS0OwIj1dvCyfw7OTIbnqsCC8RSMk7FHCrwOrUHT60xfOjGx6EZ/tr4zWd
	 q4xaQYq8ARgylxRZmPO12VgzDHz1n/WttqwkrQ2RLkj9TyYKe1qfc0eVlTeKWXW7BqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
	b=mTj23x1VP/27Tvdk8yYnLUzzo3L3GJ5cQcdzAJRvdK6IduErcF6uLuchSOnixo1+mm0n
	 kOYAbLkFRTjbRc965zYRO/bBFPJKbIzJAH0GIXbOpqcFzbza++FPo9d6Ce7XrSE03YXIl
	 FTVOZCP2FK7mookB4Y+A17lyyKUEJA3bx8iSBjsHqorYmh900wAAaZ2WXcLYQlW5Y+xH9
	 KQZdgWHU7Pdamn0idjg2vazidwuxsJ8NoiwttxycWoGm/sPKVJg1kUTflhcS8jk++yLaD
	 Usl+av86x9O5GHrbUiIQzJR+d0q8nN1AzXlfWPX2RO4KS+1tmR4DHG2B7HMSTY2pcLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=I7Uh+08h;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF28606A684
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF28606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=I7Uh+08h
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso15109585e9.2
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 05:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796909924; x=1797514724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=I7Uh+08hbm2uYYxgCjp8ISuB2J+SLYoREAOKocCuhfAwzrCRLw7B/jBISV4jBTO04G
         d0vDGT6UTyYkBIu2D6A8HvrOpmbekLOfD1DVu++8m5mJn0QUygjnWjpVMa0saD5IoplP
         3mgtuQBb8caMzl7PuN4nffFnlepCR1PhU1/DwnhnigzUUcdAMpGTDL5iHiHWI7jbE6oT
         jgdw950I5slqxPilH8j9z9JQIz7J3abSnBI5NvnOyWHgVM4386jUjEH7flrZc2cLcBSk
         absZFQougmbWw9YneQeDhwjxniYq4JDw/sK19SVph5+yFNXqSLyqomMjT0Yxxm2rp5zm
         ABRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909924; x=1797514724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=F6IKpJYMtCYUE2WBG9UQWSjZRz2cILjqvDXa8IwErYtsnrFp9qcMRoZ5Pl+lHiKUTJ
         lzse6z9TzGNlxDMsXEmkqAgr5hsl/geCYgqi5CdbsgFyuTOukNwJ15OBltD7A6JQGW5o
         +IbF8MewExBUf2izbGBkB0+ugFMy5vvNEgjRmtLLbxmvIhSRHWH4iZxK5QYhb0q11cts
         NHlK8v6MEAMs1kHVV2QWEkE7srE5TV9V9bU+gImOG7lBaGryj/4fQisWL80aH+I1fZep
         u76PhddPqPcc8eQTJpiX+65w/p+9yy4JU1kv4R4okE6eaxvXBl4QjOrrctHckfd1TTTK
         O4Bw==
X-Forwarded-Encrypted: i=1; AL+hErFjbsXOGg3zXivB5zG5yMg+7Kdav79iXy+oKzoB/QzlwFWdpD/3eKx1DG1T6tl7/kJlLAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8iVdK5b5G7KM+Hb+LZdqVNW2E7AiY5ZC9QLKlE1080XXHqYoF
	3k48UGwD+4RtDi++96mDfEpYBa0zJnTT0es3NVEtWYA+zZ1r4IXkSeD/buegtYL1aho=
X-Gm-Gg: AZFdTZddHvCr0uiStozyT5/6VNg/0oYiTiR6x+vMYYDklT9iUqO8i/tbVXaXm5c8Fu7
	a0pBsHPem+qjI0IV0+7Tm1Bh6hkQFNHsCU6dVmsG5EmQw27jygu4MteXgxAxHtduOanHtUm5BC4
	tJwT3iSSAW+bB8aFgTQoo/2ILP0dE3+x8uanKRxLzdt/Fp886faKKxjtXBXa8CfUCe/M244+u2N
	wK+/SbtzD+BJzeCV2V9iZI0N21vOhg0IkNAYZclHCSaNd3ftfGxrMpno/DXrJimqXKO8tXCrCFs
	5jea4ZJ8FPAQGIOZ+UKzN5XPMi/CM7Nxq2ADI66aA95AVHj70EeuLp0qC9lgJqWnmZrpsZMfqnj
	36T1sRGuERzW8nsoUp/1HK71QAzLSgxNo3PMgc9y2fcUYb0gULLh8PEEs/UHo75xyTv37UQRd2w
	RdBZs6IjuioTV1ikKxpbq0RbzQg5cCdeZUefjUtjX46ad6REVeEVTMEH9nFHg1/AX9KTDWDy9x2
	COAwhre7XIhFNlNQ59gnvdjJcuzDeDay6VbeeK/QJrUQEytmefff1LiyETP+ab6Zmbdqlc6x+eZ
	FK//0dhfxzqXnuPWY5Cr2vmpHbCh6+czeTR3ZA==
X-Received: by 2002:a05:600c:699a:b0:4bc:1c3e:c345 with SMTP id 5b1f17b1804b1-4bc1c5d7632mr37631945e9.22.1796909923946;
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm43809945e9.0.2026.12.10.05.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Date: Thu, 10 Dec 2026 14:38:39 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>, aik@amd.com
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axqq-zZT0WAZGpCa@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <aw16t1hwXcT89wRd@FV6GYCPJ69>
 <20261130203538.GB114472@nvidia.com>
 <axAlm15gTqRk45XI@FV6GYCPJ69>
 <20261202150802.GC868208@nvidia.com>
 <axErfyEaDkjcK5ri@FV6GYCPJ69>
 <20261208171629.GC139675@nvidia.com>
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
In-Reply-To: <20261208171629.GC139675@nvidia.com>

Tue, Dec 08, 2026 at 06:16:29PM +0100, jgg@nvidia.com wrote:
>On Thu, Dec 03, 2026 at 10:14:32AM +0100, Jiri Pirko wrote:
>> >If the tpm-ek isn't signed I wonder why it should come out here?
>> 
>> It is what the report signs, one step removed. REPORT_DATA of the
>> SVSM's report is SHA-512(challenge || manifest), and for the vTPM
>> service the manifest is the EK's public area. The verifier cannot
>> recompute REPORT_DATA without those bytes, so the report does not
>> verify without them. They are also the point of that report: it
>> tells the verifier which EK the attested SVSM stands behind.
>> configfs-tsm hands them out as manifestblob for the same reason.
>
>manifestblob is terribly misnamed, manifest should be a *list* of
>things.
>
>Just cramming a raw ek public in TPM format in there is weird.
>
>We will have to make a yaml schema for AMD to see how all of this
>looks..

Any volunteer from AMD perhaps, Alexey?


>
>It is tricky because the ROT is issuing several kinds of signed
>evidence and then the additional data helps to understand different
>kinds..
>
>There will be a signed pTPM EK as well..
>
>Jason
