Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651370;
	b=UOPGLsHiaDnYL8IIE68hSoryh4jg4PlaiZwt4c5VD/nM5rL8/L1ha0I351EOyxUC7N3p
	 U58GfY/iocrxi5zhnZxFDDnR7mz8Y0YooLlT4rvhFeyGxsBvll7nCbvpwTrGmeGu+1voK
	 /iioMj+5fPnVs/wmpPYM0hPf/hi5r6xfXBFvV1zT7wj9TaxW9rc9b1nfFJ2YBifgSmp3E
	 VALvrwt9u5KWYwjiMnFUQFqlKQLvkIBGE0gNgrTFt3xaxSYqvx6rVfe5C5+4hIfa2+AOA
	 3RGFt1UvJiA2O3woggq8trnCVYC2ncSLvyY51vPlVxUfj+lYo1hUhkvi5+xDa4bDRSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
	b=i2ynyLuMx81nZhujT80pYWyxFLJ2Bd6tL/GSxm6444SeUwlmOPETbydMqBBn6XkIOmvF
	 Vc6BYj/ZFtx4r8nyLfX/66a1Mz77NmQc12UjgNSpCVtCBL2fJRMb6KXWSGe77EjDPqenn
	 n3bmxLaeI2F3Mis+wpQYrtdgCl4cx+Ix6qUbpl3/hm0efvD7VxxnUAjVfTribO8+NllSv
	 A1PZ3ODQ4AKSyrHNsaNQoTcBWEngnYksqTEOCzE+tENDLIhMXdlYPWbZ32t8Bp5nmJqIk
	 q6uANZx6FEIxAkfVWDllqUygawQuM23I+OXrnZKkXV12ynyMeUa9HRm/7wweK+5U9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=fG2gB8Ni;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BFC606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 13:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=fG2gB8Ni
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so35582305e9.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 05:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796651368; x=1797256168; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
        b=fG2gB8NiLDUqQt6r4j8qPENc6WdExWchuOiAb1XWARGB1/Ayarj0NV+g+Jpp15FYeZ
         9cIPX4Btf/aejQ/HSxXYxofB42ArzN1jenUs6PGSecEX3rksfgwPu/dTMc4Pdqh3KiuQ
         CreMLTOa89qhQQ1OCDnU2YdU6Cq/+9GqqeVISYdfGotKYqa2v6uPzMmaosFGQJY50inV
         xl5c4lJwZC1YKhKOZFS9HiS2gl0OS4wmtkNQ2/h/f/9BEaBb6dXzxKfTV5c0sXpS1P2Q
         Qvl1V5Fo4sv3U/HL8Wz7w9hTEzhambDwbxFLXpnXu+0GPjV8DeN/cMpH2pObARlnzsFG
         4tAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651368; x=1797256168;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiRsSpZf30u9ddFG2BR/efSKkuCceIzNHALSklpJAyk=;
        b=trtU1vaVw32fluUK0vRwdBYqJPJv32I3EAXUQqJx9BlXj8QVtnHkfQmMP/o5KYga6/
         SBPkFL+j5xQwJEjjzmCFkWwbT0lSJBgb88QUd/EEeYFAa9OEryCDtvZiIybix706RRnf
         S6zI4LCV+252OU/JhXoHK4jhAD3215eXjGgRwTxfg2aN1CrXqBTVKI2qDsFmpewhNZ6n
         twTUWzW3mbYOYxujWdvl6eK0O5TAd7/B1K8fd0UiOSYmcNx0rDm4b3iyMrXSMIKIII8N
         iXAnIQQdjtI6ddGT6ONQ/QVcbidp8qucEG3T3baRwQfUPqWkTzI1NghNOO3x1QLtnK61
         breg==
X-Forwarded-Encrypted: i=1; AL+hErFMMMX1NgTXLbBpdvtqRxKq1doGj/K0sb51i992w5Fqt3QAUZOamHbcM5HuB2OSdlslJm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/V1KltMEHNh+fq+Cb4eIGJkXk6rMLLAUkJLCjsJIu3I4JMOYB
	20A87k8SsXCpt12jZPITWfDVOL97SQ0/JgRzOpif92xUcvow45L05LfhSoOUFXRhdNA=
X-Gm-Gg: AZFdTZcBMTz3yYc0IjgFYAdqHs6M3IKqh3TnPylk3ppCefq0tXizS8AW/nC1gHrGsng
	mHGO3QdXv8TInYox4315gS8astkgg9/jP4cf7Qbh69wOL04Y4PTqD2ZmdAwri4Nm8GWXNGkJ5JM
	PvPvdmcRsXhZjSElDxbecfqaVOJBpIHvgoCMqK0OYqnaqX3qI2ILE4p19CMNhq1IBMpgpOHPR2e
	iZAKdZdhYfhZv5bqyQIGGxEjO7OEQK98WkGttW6cIckFiv+5EZguaoxmze0lOouQW++WHgwb5mk
	Vcsj/8VueUH4/tDQy6xbyOGI0AnW6J5RhnKfPLpfrFMdkkciGJ/Svkp5/qwDNeaVOSg1R4Q/tyJ
	ItpkWKKGz1xK2fByQ23XmsKYMme0rMAYKrkUwN6+Lr2mZW1poDcHHVL4B2pXLBOPqh/bAXG9Jr+
	UBViQqHtXtNUfcGQ7f2EUupd2Ehi2w6CL9a5i0Ty9BV3cqK6REWxSRxgWId6BQfMjCZ5fjaxgC+
	8t8NFIJpOJ1JTnVWuPyGkE+s2eVUW3AQmqO3FC0R0wUVbKYxRHPEnMO3KQHcWdmt6dZnG2NE8xH
	lGS28YovdBI0R+Gj6yumkJSN1Z78onJwulKs
X-Received: by 2002:a05:600c:3b1d:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bbeb8df168mr196804825e9.33.1796651367573;
        Mon, 07 Dec 2026 05:49:27 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm267145555e9.13.2026.12.07.05.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:49:26 -0800 (PST)
Date: Mon, 7 Dec 2026 14:49:22 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axa5KNdTgiGop9RV@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axKOsolwxcVp0oxE@FV6GYCPJ69>
 <axL5AoaIN8KYeaT8@intel.com>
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
In-Reply-To: <axL5AoaIN8KYeaT8@intel.com>

Fri, Dec 04, 2026 at 06:31:46PM +0100, peter.fang@intel.com wrote:
>On Fri, Dec 04, 2026 at 11:00:51AM +0100, Jiri Pirko wrote:
>> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>> 
>> [..]
>> 
>> >>> >The comment should be improved to define what consitutes a 'format'. I
>> >>> >was advocating that the format should define enough to check the
>> >>> >signature and the challenge universally.
>> >>> >
>> >>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>> >>> >
>> >>> >Poking at the IETF RFCs with AI a bit I think it should be described
>> >>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>> >>> >challenge and uses the CWT packaging which defines how the signature
>> >>> >is placed.
>> >>> >
>> >>> >I think ARM uses this format too, IDK what AMD uses.
>> >>> >
>> >>> >The EAT itself should have information inside that describes the
>> >>> >"tdx-quote-1.0" idea, so we don't need it externally.
>> >>> 
>> >>> Perhaps we need 2 attributes, "evidence-packaging" and
>> >>> "evidence-format"? This is a bit unclear to me to be honest.
>> >>
>> >>I think for now we can just have the packaging, the "CWT EAT". It is
>> >>supposed to be self describing so userspace should be able to
>> >>understand what it is after looking inside it.
>> >
>> >Okay.
>> 
>> Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
>> find this anywhere. Could someone from Intel jump in and point me to
>> where this is claimed? Peter?
>
>Hi Jiri,
>
>The public documentation is not out yet. Intel should publish something
>in the near future. The DICE-based quotes will be in the CWT EAT format,
>but I think the exact details are still in the works.

Okay, thanks for confirmation. I will make this a generic cwt-eat format
then.


>
>Thanks,
>Peter
>
>> 
