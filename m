Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085634;
	b=QFjfCBdIwPJ8ykYEQsYPMXN9owgGQmnZDIF9ZeiFfUktvrDZZeJqXQlDZahykGKFw7pv
	 ajdrZ/3RgCRGtZfbqo8cwOzYsg8x2pn48DgQJGRF2wE84Kmc62gb8FADZdYLzRLPBvl7B
	 4wXGuNPnHnVsq5EVMv/guia5Ff0ezWCK0IqWrSqg3FAKzoB5NTeX8KxIVNu+/EucWSg6z
	 8rqte5xglCowvfIYKsKq9yuhpxP6Il1HnIuZI70X0ee/zC92DsLC8zqSoEbggEVDF1yzi
	 KvtkY61xssErTQmrZYhHsdEPKclnA3O5jOcdIl8WOgSQqV/HAux4cwCjSH1ESmXNqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
	b=Psti/1Za27mpLMdUJhDY8YhBaUDSubQg36NvgZ5Tc1o7oGxQEtY3J4pXCvrUcGQoIgAm
	 nKrrICDO+t0Qwezdil3a9aiqOT1R2MqeRQJcbBaLEdKmqjBxpzV73Y/vS/TzZJA57mOSc
	 mdZvpkUJWEWCKo1OAnGvGWBYop6stpgx6xmSegA/kjlNivo58nzp+umlL61OJNTOTPkv7
	 1TAfMofAIDiyJLSHf0Av5ln3GX47vs8/ma7tMLGUZ2EIbvn0GG/UnTezi3aoMgcZErkcN
	 DMW45aP1Ll4AfMLzLQkyDzFOE7HPjzwD97MEpWjawYKKZhOre+1/KVk0l7slWXy44gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k2QKPJv7;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62E2606A333
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 04:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k2QKPJv7
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f75a56b914so178875ad.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 20:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798085633; x=1798690433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
        b=k2QKPJv70yESfNHSkyqy5zR7fZf5tfZocDDOQ2Ksc/EAS0A7GQIOK+y8LvDoPQE68T
         re5uve14nB8EAnrEz6kBC2zpHdOceAvnKCRCgmEkyR2icCYMAafokM/n6w6gP/8cF+84
         EekV0mS1weLYB5An0wln7glEZTWpUh4gdi5RescrXtHQHrJfsapJdVoHLu9SCAguXqZy
         WGuESzIcdmDqcHiPDGS4WbXvrFxbR34tjbDdpp+ibtfmqNHH8BaC5ly4oJpY+8Tllm3p
         wRTs/mDHYW2HTCwkfsuq6g4LJjNutjS+pvCTDFIk5DzEIB46iCEEa13Q4EVSfiTzPe3h
         v+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085633; x=1798690433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzxWYIDa+jXdzN4LozK2jSPHsAQPHhIzeAmANQDZbCA=;
        b=Zvrp7hFxFFHr5mn4ZIOy8qt3kNs5bsRyzO/eH4rj582O+H6KKJB8bqx/X+525Cr+lv
         ziJs72ldwip2fAKr+we5zHAJQekLCqithIm9txzSYR4DVwXeI6Q4+OztI0V4w9gME4ik
         yrhnIx1QrRMbo6+wTM4VYPcU5xLDnCoEaMcYQLwGpRs3C4i5VxoMA/n+5cUsCaFY7nAJ
         F7ZoA/co3baMK/h6iigysX90eBRC4YQvDP8klJYDvzQhSAKsi2rXTP/IoS3dMvNS6ip3
         wp+DemGy3yuYoufCalGwBAfW5ZIBOa1xIDPPwDjdrfu9Aegcsb4rgtJ+h62zU88OyxJ6
         WQtw==
X-Forwarded-Encrypted: i=1; AL+hErFjpjGLFu4EkMzecpfTUv6uiHk5KD5ro5DMBMVxkbW0wvFDCs9MQ9/+XmaV7nk9fwnHA90=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpNIIQG5AqmIISoksrYoi4d1aWkJ5VigJwrXbBE344lYwlsRe2
	OJctJHuxw/8AEb90yw7wJp9B7egQOl6hl4Uom8mLiVC7Moq6DKLdU3ofpaWR7WRF4Q==
X-Gm-Gg: AZFdTZfM80hboE53fjRWpW7DTV17AJHRCVZcN2QjgdCFpTgnLM5Vt4xYFQMx99YOlHs
	ehv0wbbLAEyDj39PSiomKXb4ul/jGVGbLb1LbjTcdFJTLMfxWG/UuvsqQnmP3IWfaVKd10TRYw2
	Ji7pVM5bcGUAvC7UovuhzNlXUOUsyjW+6FzSyYhJLbq05ATELz7CFOcLvOtWsROIqwbxKLBrPbj
	hDtkASy/5BaBAxyNfgPiojfJernFwMKvlZ2HwsdFpRDj1Ke/pD+HdEfI/DGM2sjYowRbmgoeqTz
	5UkmLf23Dylbn3FSM9cjHwdCCNWWfsIpRQ6LXh4ZkFrzwLBYPgXFSrrz4qUxhDTG4pvrikGPFzw
	Ol5cxUCbDPevyrBno224yjEVw/MsdtGc7qyrj1812VdE2cBwswBUBN474vtiC+K2+S8Y6NmOj86
	afp9u7qTGTQfy480CwuN+dttpq7FKL2BJ6HOvS5iAKobrv1arpzndOb2A7gpB2tYCEiCN2gKnG1
	IXqjKaOYYm5W3pMgbAzj78cEknZykRXmkLbTOF1vcuYapvEQTT1Sjl0+1XWWyInFbqKn+Xb54/k
	Emr07f2pih4W+LWqGd7LmZ9SUL0KU/PXTw+2l8RTkbs01syZ4EZe2MmEYd3REtMvJmLqGM5uFAS
	n1bQjdHL2vA==
X-Received: by 2002:a17:903:b06:b0:2f5:36a1:5c32 with SMTP id d9443c01a7336-2f767e4212dmr7190995ad.5.1798085632518;
        Wed, 23 Dec 2026 20:13:52 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm11944975b3a.50.2026.12.23.20.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:13:51 -0800 (PST)
Date: Wed, 23 Dec 2026 20:13:48 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 2/4] vfio: selftests: Add sysfs_hpage_pmd_size_get()
Message-ID: <20261224041307.GA2424706.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-3-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-3-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:57 +0000, Mina Almasry wrote:
> +static int sysfs_path_get_u64(const char *path, u64 *val)

Can we use the existing sysfs_path_get_int() instead of adding this? The
PMD size fits in an int, and it already returns the value directly, or a
negative value if the file can't be opened. sysfs_hpage_pmd_size_get() can
then look like sysfs_kernel_warn_count_get():

int sysfs_hpage_pmd_size_get(void)
{
	return sysfs_path_get_int("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size");
}

and the test can SKIP() if it returns a negative value.
