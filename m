Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087665;
	b=ysnJRfjlffXAmke94xKODcob1edPEBncsiXOJpP8xRkKlwlGPfnQ+fApjpGZ+w9sKfDg
	 3a9l2AH+QPSFCe1GX22wueV9utIIokK7NyxYKxJuhDk9LUR9oCo8/X/mqotnZxhDcLV/3
	 Fie4+36G9PhIK8TOhQzy21yz8XLW/qrupPS9TKdBH9fXfvDMb0lh+mrO5YEGLYKVvSrxY
	 Z4t52OsDQ8kDq4D19smXOIO3ZS0nFATYBqJr+dSLXOxj7rjjCb1XAKp61BZNEFZBZ2uRt
	 ZLJREmnNNlhSTd/unBUIM6bwB/8bZo/hZ6TE//f7QlPb5JkWLh8XfFgNGwqVXYgMRDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
	b=EQKmpaz0ACrzlSSIQJ78l4y8Xl/tEcRfOUuZanFQdn3V8LLQJ3SCCRsGiCJbpvrL0aJD
	 9OnjCmBR7NqIDJdfntZD8MtxIcmzJW7PJ7ZYja3i20bBjPWxlceaBJNIJUXY+0UUJtw1j
	 6FB8lahg73OvrpLMrCdVyu1ewk7WZGj/xRqAJy1L0r6viFi4XK022X9Gc+vC7dA799PXe
	 Nhm8Tjnu90OqNo70cgvvKd4NOWCErRn+qG2JoP0zM8DvhSGTEq7A/9bNqghblnTbRouR/
	 jEr6uiiFRfS2R82RGauTmztHvFH1NxongVLjfy/rArCdR9LvPCwfeGy7QNJZxTn9pQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEk8+Tk8;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C2E606A336
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 04:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C2E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEk8+Tk8
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f761231c6cso157495ad.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 20:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798087664; x=1798692464; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
        b=HEk8+Tk8Dm9Cf2MOh3ur0cX/xbe8kFFt9qCXMx1Op8SvzlnesaFV1wc6FvMJsLEe4R
         L6WdJva3i9zAIRCC92n07za37vVjSN/9WQxPgwqQEkrwIGSNb/mm7hScFpg607duXE36
         F9yciLyGHdUtw/3C/9f8ZnFKmwLkTG6qDSPp9NFWnPGpOhzR0ji+9+bRg7/WVUAixiO1
         T4tHD7WffysUpxRtHswdM+x4wkSupNJj9UHbCKKGC6Afaw8RtNv1Vlf3/WOGUpJn13Iw
         Fsv1fnhQLGvTVcD7KLpr0XcSB2/3bEtFJ4lrL4uUhwJ47IHV2dEjE+kwWk2i+mvFQNZh
         i3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087664; x=1798692464;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGPigXTzwkiLKGYz4VwH8JCmZ2UAeRplxu7GyWxhgT4=;
        b=1YsD6WNp6zbEAJxiY5l8XNc5TAmgWUSuO07uqCJkePZr/PZgCX7JP+RzxQ/p+zJ9v3
         X0x7IZJyBht8kd/9/f4lQCiy2ujstntGrJXlwpKoW2RWpMQKzAYoIN/qmqhkf9pilEH3
         TbpqJMGt+N3M3CqSGtuQGhf/19PwJMKt6joJzXDjMKQOs9BOxc2JqvPLy57QsoGX+kHY
         3MbHABY1BOx0/G7GkCTNE7fUoabNGVWQZQdYi1XVV/ds4F3YXjq5xh15qf8KHGqlIlSG
         h+O3/EYa3ptV6ybek7UlcCJQTsrvy6hnV3/ccbeEwy4CkNNem7GHwM57jVa05d3x54lu
         uxjg==
X-Forwarded-Encrypted: i=1; AL+hErEQYm35f+s1qfPuGgYkNq1rfkEtJ7xk7neFduolIVESgwinh7Cxl5yeW/r1t2wptCwiJdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVz4de2otoCxDhlNMJ1LFosV+nnFCFsGKTtO3WorXSBJU/reJb
	scsiDchFvglUbvABR16Ne5qM2Dhz4OBIfZIyjaJmoYPtxYP50jwMQ6iMC+20Mamg2A==
X-Gm-Gg: AZFdTZcS7GhlyACptuZtd7uh2OArvnw9Rm8YjjeQVbTkbg95infwHWE5WX2Rhr9KYrq
	O5fB2WUUN0s93vHt4WEw6OZenczJjNC6eTovmif29gFjxpDM6Pu0CDweG09y/ZfYXZ42rzHPDP+
	s7AV+fHfWPshz0wddixAH2F2N9IP01iRQjZEW23dvXquX8gN/oRCQxH6m0UKzokWrxtp2m10DXp
	raouO8RiDojflrL3zosPvPGVOaZ75p15zbniUZblZ+xyL4oU3ukUUVaDHl7hpVT2nwqS3VR6v6/
	7TXWVd6kTMQuNma7t6h0ijqnPR8XlSVyDGRHVP/37W5X+gt/CX42RlCPCkOoPsOulg7YwQfQIH5
	UK//nsibsLqZXV1Zds07Np+JO/9z6Aa0CrjfNltEaDMdm33N5prYI+suT/iuHOjXifOhNbejNVr
	3/E9qgqSSUh1A6QlMDUr2/I7yL8u4RqknZP4P1tqdBId1YEvDS4hCk5UwcVUo1rTXVQrYhjbRI7
	fj8MTqlMeOKx1tp6sygjpWfg+MwfVAzGzHQ8iLdAFzsG8u9oh5i2dy1UojczNIQ9OQVLPkBsvC2
	/w1/s2/3oDJy1GcRmhJ0n/Db/8yWms624pZk1DUFG1Ti/1jkfYOHM7Y68zAQTcqmxpZceTvRoqC
	0nSnG4sUbK+oeag==
X-Received: by 2002:a17:903:46cb:b0:2f5:96ef:d10 with SMTP id d9443c01a7336-2f767ed84d5mr7258405ad.9.1798087663881;
        Wed, 23 Dec 2026 20:47:43 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm20999536a91.1.2026.12.23.20.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:47:41 -0800 (PST)
Date: Wed, 23 Dec 2026 20:47:39 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 3/4] vfio: selftests: Add procfs helpers for smaps and
 soft-dirty
Message-ID: <20261224044609.GA2503368.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-4-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-4-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:58 +0000, Mina Almasry wrote:
> +		if (sscanf(line, "THPeligible: %u", &eligible) == 1) {
> +			info->thp_eligible = !!eligible;
> +			continue;
> +		}
> +		if (!strncmp(line, "VmFlags:", 8)) {
> [...]
> +			ret = 0;
> +			break;

A missing VmFlags line returns -EINVAL and fails the test, but a missing
THPeligible line is reported as "not eligible" and the test skips. The
kernel always prints both, so can we assert in this function that both
were found? Then the only error left to return is failing to open the
file.

Other than that,

Reviewed-by: Vipin Sharma <vipinsh@google.com>
