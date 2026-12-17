Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=O5WgXBHwWEd0+BrPJSW8PVUgQpeZVSCp983LjUPI8/1hyvVzxUOPXLLex46XQtQXM+YW
	 LNz9TR892nV44kKu64vor2pV/D5QIIxAbG6GnPYTONI+59DrBEU+JW0y2FK6rLCAOX2Tt
	 yJUk02pJklYYtd4HRHhctWHzIjjVkA3kDZuU8IK12su00QrCwdEIGJ3KVi5pLoeoFVd7n
	 Zw9v9unlPtZjyt4kcg7KVFxl5QL4+Eu6BI7NiN0scxh8ySE3oerUJr2H12cArZGpVlJzI
	 UajSUHc1n+YXYKQXvOA2yp5cndZq03o7S7A1EKoF4Sy40yyexD+yUSpA9tgk3MlV9fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=BjnsdcgyrC0/bCe6eqpT+1xz818c5ebY8yeA20t/DHcPJnIcR0blXdXnROWUkU/X1CX3
	 Go/OA6VL9QqNfSTNfCh0C6vcsziX6WWE86v8ot2W0iebaJk3g36T5SdMHstBU1FZz2zkU
	 mLer15a4BwV8zjJsCeMPvVS+vQl+FY2XeE7Ivgqk41aKwfKzDCEyoFiFfiI7g4FYDUe7v
	 FYR0gbDytL5McaHzYAyfr8j6Js/dzg6bdbPm0ouy6Kn+d7CVLuiWnX6wvfcqi7651y96S
	 kvD2VLzI3pxuuePliUhjX/LVeVyBh88NafJjL25SXdEdoqlhB1j3N4erZ0q8g4cAxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A635606A331
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A635606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so320980f8f.3
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=MyTfnCo3U0/U1l01wuH9HonARBhelSzTQop7F5tEK0nwc8IUN8tHQm1PcvHLs/qUke
         fOxeFRHigg1yaJ5cZn1SmexDQRlr+fh2L6VU/UAVmirI2NMyxeLecbxOxhABZnmqYgYf
         ADL/YOX/tl6YnqDjXB5GHkG+E4sCCVJv3iFIzDBpMxhIViW9mpOKGJnfXl5OBzdK5ytM
         mqLKL88QGIoH+d87/HYV3RNxUHLRkCwdLXu6DsUsugEcI+DcbheMExkxvZ/BJNpDtGFc
         pmYsppH8E2KMmh7nBelGIAHJlnClOBDUvQAxStZoEFEMiPR5QPwMD02vYQC6NaKEWME4
         ropg==
X-Forwarded-Encrypted: i=1; AL+hErEZK8qaRMiefOt/6pRq6nMbCZ94ozglN95Dt5ds1W7kBcwaEBD+Y1MxgVeBgmb1FCwVkQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLTeJg2qmwE+ADGXzqJwut5jLwrkZNEVU4BYorBMr8j4Ll7zzh
	7DeRnpcCuRuG20TsJqaRu4inTiASuSNBBJMu1ZmnFEq6EGSJQNVSnHvt
X-Gm-Gg: AZFdTZcMx5mdz1ogJIgARPKitjp+MhIzBXzjRRumiJVrpEDZlFeHqC8DDwT0kXbz0vN
	/2BlnrrstZPqBm9ievo+bQNEvnOLxP/IAefXXdffGTRLWa2jvAr7KlhvfAz2o5U77jSHDM6ejUM
	007kEqAeDgvvs/cGE4yBAqP48w5NehEyPBaQhsuYK13g04/4V46anUm5pKyhzZikWP4SAcFU0Er
	NtEBgClcf/3K2gOVRCsQoVJsqkjT8mpE0mqB+KQ35OM2VtySOVjiDg8z+0tkxsFiY08ZSYbU/U+
	Pd5Ncv93qmDd+B1a+Didh+2PepaISKRCqNmiJInGA7vqWsHJwpuzqgwc6JfVAgVsTqJ+fqewR8O
	I7HiGCN7dRghkfxW+IEqe+fP9A/UVGxzsJM6SkupjLf496WdaTEOaI8HwDf5N2Slr3LyK/N7U/e
	CBtdlX0/k/cjSW5D7+Db7NcF1p0vifrapu5vRwShc2ko9GNJS/+P7QJL/GFGaWnqr6EkTzvnW22
	2TljTMkmsykVy1F1YOwZH/eeObgYb5uqKDg1BFgzB+aOhNolu8DqiOZHhIskjF2+jHyJLzZ5Kxe
	xrNVxQ7JzvBGp/UKIZODdvlNPC3Xe7HmXVbo5ZjP6CKYUUXLZqb7JVa3EQdOBIS/1W5b0f4BwTp
	g86/LynUw7cRZHCnSi/MA5k9BXw7iFMnY97ByNFM1MhabGY++mpnX0pNcr/REMzCtBA7tJ89vfz
	RYQS4ZPzSeqUTN4g==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

