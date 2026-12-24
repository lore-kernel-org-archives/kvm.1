Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073910;
	b=4pfqajcCZeGaJE/8kj2w/7ONK5vALV7Rnpu6eQvbYnpH3JNWFQ2oq6pcLBxLWwhIS5Rf
	 J8Tufbwz2wH71I/9VzaQsU4zXZZmPLzM4OAzFNgS5m2iITHkm/EFsTqNkuzXrmFAt3e1g
	 ArrvxCFbauhjpHc3tQTivmb4Nmi/DhoKZPM6ylJCupgwhAmFj7xEZvzsmU456uwD/keJ+
	 lnm1ABqyydwDpOk2nztM9KFmYL0x7HOOS/Jk29Njx235jwxg96PKuL+J/tctJ6wa0RvNt
	 wEQOFMuiTjqdGzK/ZJzWjFaFpfxNC3tX9O4dcW2t9yKXZXLr6d9AyWihTBlBSvX/FVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
	b=tGxo4etX+dH5M7TmifKWrOpmEocN5xpNJET7wssZTzkJll0wQeaJT7M8qg9vUD+grtCm
	 kcIsqITcUP7tVCMUfx3SmmYLCWy1D5HkOrcoZwSJV8LEDdEVhafjoNas7/lhUzRfywWNB
	 lW4lYcmsoP9dE46LBN27i5Uoqd+gTcp3Mss3Oto5Ai51iLlgL9SNIxO0JBJ2ejPE5Nn8K
	 PmWXeYWILBhbGCCIaWyPAONLfx5EEgjAgQjLwAzvmU74o1YijJcZ2yYEGv+5787w2dLlt
	 qjpuHz0+MGyCBItqxTaf2vGPyAKkCdJk/XgcJBradLh6JlzWS95sjZdFONJDrJE0f8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XiT5Pr+G;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E46606A333
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 00:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E46606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XiT5Pr+G
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f761231c6cso151705ad.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 16:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798073909; x=1798678709; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
        b=XiT5Pr+GFEjtFpA9mkNlUTnahFtJmtGUTS5Brlq/b60TgyWf88Byvn/4/f9BPZ1Sun
         7MUSDwLpNfw68tlzMLDq4RnP5YJAIJQHnRGyVct010gUvIegeatgzNVR+yOV3uS3rwli
         fO2xMdAiKpbnwJQvGbF9BQInlla9dGCr430PTChANIrkrObHu9911oXhwan2hXKFBn4K
         LtqonbdvzzmwczbXWuRiJRwbkrpl5Z+imu3oFgJvd4ZfpNeJ2z89adWN8h4wgqzvrhIA
         82gAbNC/TSTQ+NtXKveDMKpOX642Wmiu0DD4P1l16qfzbbWn8twEJHhDi/8cjuOMuFzE
         t6AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798073909; x=1798678709;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
        b=xY++UTi3oLRxGOAe060qJQM1Mkqe5tp1joCIz9Sx0wzuxQk139QP6pPb0SCVIOYVkP
         AJOwRTLxB6V9lUlRPVjVtuQK/DmY1iFq6pCzFdIWjBa/SNtUm+G5/xrYYlI16wHh7mRq
         xgv4TPC9KSKBSDzI1B3WBrVuh2OV8gkx/1PXrUjOb+V1fnCDK+EJTP+cOF9X11DRRzvy
         iZ+GKSqHDYw+6zNr+tgVZ32UZMXXSIdxyW7vmTfc10sozQZfRM6Wr3DQM9l4BwWEdw0O
         5qDNdUzLjxeAzOfw8Nw271ImxVpXcUR5Lb6QnDCtninzveMkyv6z8A+RmUz4Q/KrumDC
         X56A==
X-Forwarded-Encrypted: i=1; AL+hErEY3u74+VMZYE87ajnJSR6tkvZLdeJRkJK4KhZwkioGiwhcjcZm4yoE3bNi4zAZ3f1OVcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVsHL7i28dz2KmgmQpFlTLgjYtQ5RCGATh4TAuEA5pR1wt4wGn
	uZRDZxWPc4tUfOP8AyR9ESGzVdPoC/XVvEve4OrS3xz/FozoybHDBUslCj/aUCjGcw==
X-Gm-Gg: AZFdTZeisNANpTtdK8Xxqr1ALf70HHsqqh4U2ZdoZhFQ5IXQ8ebjoxy0Y6Oql5meExD
	D9103iJINi74VWp5mzBlVLe0otm8to3FMmBjjjPHps4qiYjV+7ZsTOqjwQpWQZeuHSxUh6c2HZF
	m1LysoZIg9Uj78hyKpOOf0mtWKd4JuB5Ex1dzPWSzRPXzEP1rjO9Horc7pL/vRYJAqPDaK3q177
	CpOfWtXlAoIpMZ6/hZI0w5890mjOsuVkyJwaLWKpsFcksSCaEonpDXnvoqym35bGCA+9ErCwuKx
	5GO4fWjzL/RTA8rUigPL//lLNbkeoDv2treH6Q5OHzsnFYfxdsa+uh14hFI+yjXnLNSKIvLjGli
	pvMTBVjsdkCZMGrWNfJeNU8ar0FhyxTNAB41jfwHqY5lfwR0KczHoU9MAWHZn0rnby2ETfpzJi7
	HOIVyHwwQABmK6IdoFinQHmcC1nDxEWP3yZWbpBTECQJKUSBThbEl6nkVJLXFGdlNavnYHewU9L
	rnO9sSYHh+tF4dcuYaeiJ+DZhbZxnZFxF0JciINzB4DqsRTQt50rWM+CWS/2922cHxuXJ7lw1t/
	qHMriYD8Q5feCZ/1LQ9Z2mbyLTbug0RoG3ZAII9rclvW51PR1Xsny05KBWk3BOSMtmKXzuKiGa3
	5EMwYUxgzHDYl0jQhdy7fPst5c+WGRyhq
X-Received: by 2002:a17:902:ce0e:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f76811b9f6mr6584945ad.13.1798073908712;
        Wed, 23 Dec 2026 16:58:28 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12204246b3a.35.2026.12.23.16.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:58:27 -0800 (PST)
Date: Wed, 23 Dec 2026 16:58:24 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 1/4] vfio: selftests: Add vfio_pci_find_ram_bar()
 helper
Message-ID: <20261224005804.GA1919139.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-2-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-2-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:56 +0000, Mina Almasry wrote:
> +struct vfio_pci_ram_bar {
> +	struct vfio_pci_bar *bar;
> +	void *vaddr;
> +	u64 offset;
> +	u64 size;
> +};

Only vaddr is used in this series. Can we drop bar, offset and size until
a test needs them?

> +struct vfio_pci_ram_bar_desc {
> +	u16 vendor_id;
> +	u16 device_id;
> +	u8 bar_index;
> +	u64 offset;
> +	u64 size;
> +};

offset and size are both 0 for the only device in the table, so the range
handling in vfio_pci_find_ram_bar() has no user yet. I know David's
original suggestion mentioned a range within a BAR. Is there a device you
have in mind which needs it? If not, I would drop both fields for now and
add them along with the first device that needs them.

> +		if (!vfio_pci_bar_is_ram(device, vaddr, size)) {
> +			dev_info(device,
> +				 "BAR %u offset 0x%llx failed RAM check\n",
> +				 desc->bar_index,
> +				 (unsigned long long)desc->offset);
> +			continue;

Why print only for this case? A matching device whose BAR is too small or
isn't mmappable is skipped silently. Either print a reason for those too,
or drop this one and rely on the SKIP() message in the caller.
