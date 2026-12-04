Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378463;
	b=Uw8z8d9xWB3yI5HAg5GqWwZ3SV40BzXIc8lhgqFr76sh39hglsh8n5p9tuttgGtkj5Ud
	 8MrXkq4I8RYxpRilvMHsnlRlTJiNVo4v6OfS4C4LcA/M0kMmDvt613hp9cixR6lmGtNkU
	 VdPK6ag9dKntNFPkf9oGsOK/JTAYeJgbsZjZv9dsQ67Mj73xA0iuWZwk/iZ2T4uNYVroP
	 MkK4Yzoqxn5xweDOX3Yqc3QulPOxvFHlh3nfBVUW51fejzQ//ztZ24hTk6OtHtxMMJs9o
	 6qNAZ3Y+Hspb5/2vJTeXss5U+QmlBmXSFWApp2Wltkbscu5cISBWfxaaLPtI5gC4M/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
	b=Hr56QYhfnUovGuJUmkH8WXdPQKjjvqPBqZUmrRU7HYHZOjscGHkHr4Kk3/OqIm79xUTH
	 cvPgOkgWWSprUp1ovcval8DjHWCbnTAz+2FezjVIqE8YR6d4r4qdet34Qt1bAQvCpLGTA
	 IrOKfBeq75i+BIzjwdk/RiqiG4PqG+CrwLpsZa6Evfbpg3rrpeLauqMff7sKxocuzZU+E
	 ZY0AkK4qlKtPxfIXq/7dt6AZ5aSLSmTXQzTJzFd83TfpK2q3IvzgzxboRczRrLGrnSE/p
	 hxwH1V4w0j84ff42IafEAYKSTCZANUMQDMA2ZgadWvXISOOx/LnFcmcZFk2peqnxWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="oJL/m7M/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29462606A32D
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 10:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29462606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=oJL/m7M/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so684153f8f.0
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 02:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796378461; x=1796983261; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
        b=oJL/m7M//MZcyzAqtbywd9zfmVkPt1ZFqyPpekOJPCUBPgaDp/kIKDIDyvu4JZ0lso
         FZjE3Nce//GkExhS3aM1wL5IdEumakOyqBZZeO65y+Tnl5rv/Wm+GJgqAhVHVCfjY42u
         NvgVZ36LBMPavNtBSXHDJITkHH6IhINo4FwJ5Ll6YrNYtqUdSlpnJWJY/4qD3eEaxOOi
         /3/hNjm2ttvZdqcpGWAg+q1AHu9hFKNHRXVr0ZVCDaWwRlEj5G2ofCC+4jj72v6PhGPo
         hw+SukaxArkLK+s6PxZpqd4BGQZCbOcq/kTT446uGFrpW7Ju4rul/TYH5R38xaC11LE1
         /0EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378461; x=1796983261;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
        b=x0yY5tMoMb8L687I2vcx81SnHv/tHmrKazCy1VgGW4vVQ3m+F1uVg0W8V4ZsDoC178
         8YnDi1BhGIbfOX9o0fCv6tcBi7uaButHXSpuPF1gGEQBmAAttl0uenriLAG3KP46Xz7d
         JxAPRJEGCPhdBANn7mZFUt46ZK2bv6cwtPsz8QH8GT1tyG6Ih3GbTtgto1zyvyvfAleB
         hEG2zpv0Mh27Se56AIHSB2Fx662dr3WF8ZFrV9qyIwSGC6mDC15qoGRMwJLrPSWrbxAB
         OcwP3hWI5ohZiHq/LunqGLJ15F0sN//4aBrlE/MPP4Ta3u/WSyoGjrMuW95GI90+nlG4
         Wrvg==
X-Forwarded-Encrypted: i=1; AL+hErH13dT2e5A3hbeb757MFN9fLcLQzosuhCKRGjDfJGaULEDXLlsFPzVKwVF9A34s6aJe9fM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Fuzr/cn9607d4zMrNHR543TcR3hvNmquE2njHsr7Mi1ICVXAD
	lTS9je08VmcFHkgokvZTm0IVRvrQHV4bGqaExLP1uKQGISs60Mq4TMf4yxWg2vhHP+I=
X-Gm-Gg: AZFdTZfSVlnrnf29SIK4eY6DiK+sFLV6+1ry+LJbXT1c/caaw2QTLWkcwrIDNlX6JYR
	Cx52UbSPPYr0BXx0JjgERosWSdGQpp5WuWhQHa5H+Db8yI2+01KliUA3EbweeYQ2GBwNpuD6tp8
	ephlWeCqxS2xnpPb+ODz13cqJ51ZCkWCIRShxNQPAxOOyG95SWaxUoOWJ+uY00xnyHLpVpA9Lwe
	h1s95B2zlTJa7nNNpn5IxMTv0G+VQOnu7p8h06ZneaGzxFVtoW+4VR3i5I4HKxsM2Mb6EzIfx23
	vthweEFOmE5wxX/rVJIwCesJUwVoCET9V8pwNSsIbVuWMXTCUOZjw8LKxuWob5I5lAlM8cuDiy7
	Bpp4La0F02enShfDKLxavdXHLsc4Y2xZoyVdi83CbVMwbV8XDaXkyJG7KxgEN1pUM995nLkOpI3
	ULhbJtaawrRk8JO8TlFdqWk/T3aLHZVkdiu3OcaYL+r2OSzFLV5fy66na9gcouN+2yRKLrcNRml
	sci7/aXlMgTb3KPkKT26iQazIJMP/fciQ+2QqwmLv88ddUvXwhwJKr/BG6jFZg14RQ6QlSWbAfB
	U0nDQIgM6f10a5EjetbTUfJuqY9rTSQcrfGE3ug=
X-Received: by 2002:a5d:5f04:0:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4d1ebd95e7amr2696600f8f.42.1796378456449;
        Fri, 04 Dec 2026 02:00:56 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm4503366f8f.24.2026.12.04.02.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:00:56 -0800 (PST)
Date: Fri, 4 Dec 2026 11:00:51 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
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
Message-ID: <axKOsolwxcVp0oxE@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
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
In-Reply-To: <axAf-XzKgcyP1Fmb@FV6GYCPJ69>

Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:

[..]

>>> >The comment should be improved to define what consitutes a 'format'. I
>>> >was advocating that the format should define enough to check the
>>> >signature and the challenge universally.
>>> >
>>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>>> >
>>> >Poking at the IETF RFCs with AI a bit I think it should be described
>>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>>> >challenge and uses the CWT packaging which defines how the signature
>>> >is placed.
>>> >
>>> >I think ARM uses this format too, IDK what AMD uses.
>>> >
>>> >The EAT itself should have information inside that describes the
>>> >"tdx-quote-1.0" idea, so we don't need it externally.
>>> 
>>> Perhaps we need 2 attributes, "evidence-packaging" and
>>> "evidence-format"? This is a bit unclear to me to be honest.
>>
>>I think for now we can just have the packaging, the "CWT EAT". It is
>>supposed to be self describing so userspace should be able to
>>understand what it is after looking inside it.
>
>Okay.

Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
find this anywhere. Could someone from Intel jump in and point me to
where this is claimed? Peter?


[..]
