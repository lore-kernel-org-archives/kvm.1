Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291753;
	b=GMXdA0Aq53X6ef5D4SyLaJYev86cFxfGKaNs1L0MEc4NSU273Wf64FcAmSZhE1S0XTBq
	 kVHSJg8/n/hWJ+AWzQEIhe5dc4ictscq4e7eZRtgRuQoJ6hh8W6CiDrbakwMBs4eLcfLe
	 c+zm1HCP0u8aadJgweIhKbCus0VmbISJ7oyX5s54Duegeni89aoawp9MUPPY2GrrKFt97
	 p8VbAGzA0euYzShxwvMUMp8Z7oOFzgOo+SnqRy0limYJBkds6kfYYDDVkBM8Rrqp5hx0l
	 CPhSp84J73fgZJRLc4uOkgK3IUw45GS3bbSVzr4ef657ohg3dluN09EJ02mEUxO9w/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
	b=AzgEjmaMnHuiOtLp0Y2cZyjSnVMzl5XWXgv/SJT3AMUCr/yR9LcO78tLSPe3ADKRCUSO
	 A5JR+RlnauV9t7m15jrDMvG17IfqrDlUlL8gZDxi2dwXox54GRTpw+UCzymuBZ8U4NS82
	 VQ3Zr57UZVrb/dlYjSaUggeKbo9ww80LBsISlaNRy2tTD3V09kM/6u3npBr5tvKOxlV9R
	 tF5XvQzJFUVI7uM15cOvH65qwZ8AsRmGHOatkZFDGkHM/cfjZ5jgsu/HwS/Tso6O93nh7
	 9DwsswrT/3c2y0N2iHS8pvajBcWa4il7EXIlk4X5SAicwpl04DmmToWBrrv/Lf15ISA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ouHog2lb;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFA1606A32D
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 09:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ouHog2lb
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e09aa5264so8133403f8f.2
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 01:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796291751; x=1796896551; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
        b=ouHog2lbXJYRXIcUv2prirNWkJMLYN7T/Ydb67cq/6YQndAr1pQMZ0zCrwC9zZm1x+
         YW7w6t6TikOvkkUtR8SSVVLvK35tadKSVnx5ck6p+EKRFcto25Q70YmYcIOW/xaQpcI0
         hLHI+pcObpn+U9IsCZSp8NoG6k+wLvWIw+0UhRcRfKOs6rujb4uH8CHWGGgMBO4P/b93
         x1hzc0K5ZAm7CJlH8VtQTK9FOeN/LPBz2jez7FUt2vvRpQ4xjajg171SlH1QO0dPpe/S
         5F0pD+raa1frlTT28qQXseSZ7yc+zmlW+4Ief8gPTGmhKE6+fnSoqS9M4DwWuvouR3PB
         5HOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291751; x=1796896551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7S7tjXZPSP7NRlGak6elqregkz8cr1qJkoi4/Ls5pJo=;
        b=gDOH9rK0rhGFeD8kZTRI9MMSqhwCrhQLZCub2mf1CujRqLLvkyB13O4Tq40GpA4+dw
         mpmQRwWDLZmXZ6o/POPqolTpZBDfox1jvqYHRRssLL3vtsIU/W8E2mKE47Mz8ZnA678t
         Ea8qwFjw+dr7yCjvAuC2fnFRtN6QMUEp1SHVYq3nuCJVxUaPCGrSSHT2kbknXsykeDHS
         F7couuPgo/gWOhNlSfP0OqsvXB6PXzGZk0blfRk97JjzPYYAo80/D0/lwt1BP8mabv9Q
         YquUjsikYlz/NdCVQproDHrSQcj8Q3pZTZIkd4icJNNR3SpxmBxY0faNf+zJGM4bFICx
         gcsQ==
X-Forwarded-Encrypted: i=1; AL+hErE9lwcVtCtxTvhJ8Ho5+Ik2mIbW+N9a/0FB0tDPxmTpDJ1vIcZAnHBYxUwh5TzJ2MXJ2LM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9im5GgLrkg2ErMbvy5d8d1wXC9astnKD/LmuS5nnj7TEusoI4+
	MEuDtLNjSLgOHJ3qVvulho7BLOSSGgSiNeMPHQLi0yz4hlPun+G5ps2NWcjg/gDzl94=
X-Gm-Gg: AZFdTZfyFXHnJiMsfYBZEo5Pz/UkvpQ2gBPtISvbmUOBklvZfsMOk68wOyifFyXqOSN
	raHMXP1ZOva556T2IkXd87xkw90PxFaF6j3Bcg4ZELdoQYxiEgH1DVRB5iwZ9GV+YF5CdhmmVKp
	M+c6+3zqMvK4POqPOHcRoRZkBg8BUVs8vD2bAECZkHkxYcHbeqU8X8Zm+x4kizC5rCHcjsYLRB7
	dwV0QyRvSPlzFR+IG7ThVVlZNPrEM+HGmhwdW3W42o/YZ2mk+nstg9KAFL6GI1qPGy2BemFpUOJ
	6M4iPhdI3P/o0RKRvdIabQVkyhobQFwJv6dIoVMC5orZG3uZ+44+51zTeYVYUalhj0EujIf7Kj1
	x7c2xl8pMxZsjo2+DlJVTqFNfFPzOtKjiBX9wlKBnkrx/Jmf/Sq2h0Wtt9CKafM8fUURAkk3FkI
	4IF3rOVhfeewgyrPEO6mbD2bHy0km1TTG+cU1a/faL+I/uTTtIoYsXk+8xN3ojBPhO+34yGsrLe
	Q0iRz04eddnFqTQLJ8d5uxQkpDHTFsd+YAaxUV5Jf3TBzUrHBqY9qGJuwMW19LB0cjIJF9Q8U6Q
	RhFVMgS1rOylrHa+/pfDlGKSM0vQg4Yde71eEkI=
X-Received: by 2002:a05:6000:220a:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4abb4b84c8amr81099475f8f.41.1796291750816;
        Thu, 03 Dec 2026 01:55:50 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm84856908f8f.58.2026.12.03.01.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:55:50 -0800 (PST)
Date: Thu, 3 Dec 2026 10:55:46 +0100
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
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axE8PdRhtkdYjn4B@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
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
In-Reply-To: <20261202201130.GA1083313@nvidia.com>

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?
>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?
>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

Yeah, I was thinking about marking the "extension" somehow as well. I
just didn't find any need other than making it obvious to the reader,
which may be enough reason at the end :)
Will think about that.
