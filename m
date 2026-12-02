Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238493;
	b=LiDG8Xz88fRIzhLlDgUYuriALFhZ/Jj5O13bN607HapFPRD893/UwB7bVNG2KLFbfr/7
	 9+MFCqW1/QmLD9vyeLmiqFyt/hZv6lcqbk5o5LSFc+XPh32Cloo6REOkn9w+Qy9Zq+3IC
	 Y1SjgMgMqkQXeb75Ssk/KStt7rfkUYZF6nyCBM5ujdFRK/O6kxUykF636pKX7JsQpJ/kG
	 pne4R+nrFNgefsqnJywkOH7ePZKKkuhy1iPOAd1OeDDy7UQUCZ2IwfgUasi0ZpVJBXGs6
	 gwjbOaXp2403IB4GnQlisjF19zzMfYNVzWIx4DOWa+NVm30FNE9GuMJwKL3MFsfQRGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
	b=k0ffopHxMD1BUue5HtP3zYGzjAc5e7ZcPJVsAoZ0MHaFg6wfYiT2wjOw/m/HLmKrYwLB
	 14gUj/XPrdIfBeOvbBen3Mjyyhk/If68cBBpXDt7m8A2jTN21jSFC0lM4xXB3qag8Fec1
	 7/3nqXwqoLXoAjpFLBuSHQjyT7IzEAytjKl9KqhsNjcx02dLY5P0g0jvIBywDyg+yeHTY
	 lffAleDMs9XwxU+nR+hNh8FVLA98vKeYzbYkAPPQv242tjRVi1ctzF6zNCHJoXLok1xI0
	 EeE15nRE+5Pk7oVPzXD+bLyp0fVQoxjfDzuzdOm5ccZAqQUwA5wvvfWn3/MJ0IVsmIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WhydauIQ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96648606A32D
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 19:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96648606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WhydauIQ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1ae7fc5681dso647c88.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 11:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796238492; x=1796843292; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
        b=WhydauIQ5IVD54PZMk+v8VRcEHL1I/8SrmJMs5MCCIOHOUc7XIy+XfrhtbiNnhTg3c
         GjWnaeMAjHzDsViY/2rCIxnJqvwYP3mxLxuc1hcrvOYyQRXLXOLBCWkoo3EvQEKbfKu6
         hW1hVdu4/HiPSY4csR5eqKR6A/1laDkoZO/DOx5wkdSprWOGxGc8xupMHgCjQIU8Px2d
         C2yuKUKY59+bmi981GzEvMBf/9Wj1GcJPOOiAjvKlKw7nFF9IuHY/4NJV5Y2hVwuo7II
         4CEr79Cv6jYX5HYURHYHsAqsmxT9XOtjTyBm9+/JuENTDxRpjJxg6EmGC5Esg6WIjtYM
         vvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238492; x=1796843292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
        b=i6pYm8xgE+hy/SngwhJ5yTnjbDVbqt30k3ESLI14gIJA6n98mOG2+Fsd7Z8K7Uqmaz
         emJmbbBP4q0xdJVxwWMkQLbeuwRh8HxsGM9h1uI5K/+akPtnzjvKHUytGw21mycClHDh
         Wmi9UrB/86mqJjrRrLm/e/5I0QoTww7MQTxSlKhQx8OtKnx9Hke/AsJDP+Ci1adF4zZh
         gw6NRid3EB8ovnJxbB2c+ATTn10eZYT8MKh4bFwKJd9wBf3Psgab4gjY/KDpi+4yLwwg
         bgA1Cy4sS+gwMqy2RyA064lFLbkX7iPIW3k/DqC9tRk54MFTIFvE5YvWGhPPAN+GWTgk
         /ibw==
X-Forwarded-Encrypted: i=1; AL+hErEgQHnz84AGYqT64iuCtpH6Kyj/yAArtVA/EwkmVzI+nQ/J9icth+dhJqt44aLwE4kKVdw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jeXDgKHReETVy0gecbH3Fc8/Il/jW2W8Sxe9HNOb95AAWsw5y
	B1NVyj9wrYX2gSTGXPtfpOJacB8cbra5hHZInXZCfqQRzM4BgQrmmNFErd1ATRb0aQ==
X-Gm-Gg: AZFdTZeHRfSGMRmXKHQnOAoK+CrN6ZbaAQtCGKx4tkEUyQe5100zrLM3F5sJePCKdc1
	xltj4hsF9MIik9V3a6awfciGAjavetZz6o3CeqVgSb+zo1p24qFeBz+w2MAOb9WcfcaziuOkmLa
	aASKulUbsdE+MFTDyzfPtNNRwGYOKHaaIMrPl3MWy8Q08sSNBRKL9E8cd1PIZDr+OxwBPBKq9bE
	mYtvQbKtKHAC+RJp/KJVt3QiEvkUZNXKsUY9bvV++wXQWOzffEPoLPRF4dLdE/NuL1qN4P5hUCC
	xVfFzILbxnnMEAsO2gyU7PCzu+T6zreNwnbIKZ5sypTuYiJ0EAyaRwrZdp5mHsUJu9rwDEwFDTv
	YYQNuj3nbIRTLB4GdjgT4KGcEkVzY+YrVf/VGhohbBqrP2Pa/iwf8R978zN924v5YGQ+lxNWVzD
	BJPx0h/UcGMOyr6bz/x3N8WIsaE9zp4bu+uOkdZgSm8yMGAgLhQm1V9RHHY5S6/pl3Hn5Mu0aOR
	iPlAK1xWK01NegcBoWA13YgkZP1/ln7ZogBz4U1AwdOw8Dz0CY6pJCiQVbg4LpHYKMpGfTT0N+8
	M6TAQzkwTvFtV5Md7JPILkJByfXQWDxWgnqVwVFajVHFfvu3UsDl45XXclkeXU9u6s8=
X-Received: by 2002:a05:701b:221c:b0:15e:608d:75f8 with SMTP id a92af1059eb24-1b5ce3e1e21mr29234c88.3.1796238490763;
        Wed, 02 Dec 2026 11:08:10 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm207906509eec.3.2026.12.02.11.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:08:10 -0800 (PST)
Date: Wed, 2 Dec 2026 19:08:02 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	David Woodhouse <dwmw2@infradead.org>,
	Ankit Soni <Ankit.Soni@amd.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	David Matlack <dmatlack@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vipin Sharma <vipinsh@google.com>,
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 04/18] iommupt: Implement preserve/unpreserve/restore
 callbacks
Message-ID: <axBsknxoYx0KMLuG@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-5-skhawaja@google.com>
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
In-Reply-To: <20261123044949.3610702-5-skhawaja@google.com>

On Mon, Nov 23, 2026 at 04:49:35AM +0000, Samiullah Khawaja wrote:
> Add iommupt ops for preservation, unpreservation and restoration of iommu
> page tables for liveupdate. Use the existing page walker to preserve the
> ioptdesc of the top_table and the lower tables.
> 
> Preserve top_level, VASZ and FEAT Sign Extended to restore the domain in
> the next kernel. On restore, the domain has only the preserved features
> enabled and all the other features are zeroed. This is ok since the
> restored domain is made immutable and can only be freed. A kunit test is
> added to verify that the IOMMU domain free can be done with trimmed
> features.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
