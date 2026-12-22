Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952111;
	b=uIdYT7JKhYJwmMfxjWaec7nQ7ZebJ32Q19zbl0aRrezt+Zv7C5UL02EEIUc4dwtmaxls
	 B05BzaUVBupY7xrLOOK1BwpMhQvjq9PWsp6/fsZnBbrrsPBVuM3jq9XKOdty0cXwWpgIN
	 S7+57OUBE7SqguTnpPPU5kww7p+3luhtLN9Ct4lUn3OpEzf94bpc5FYrZqeLm4Y7Xyc6O
	 jETsPKMZpPE6mXQOrrEmTTRYYxlxDTHrwiDDXHEPvOhcVklZqjmKibXHftKFu+YG5znsM
	 o4xn/COW1HIYPSbiPicwDkgZ4A2pM/M/qyrJ5yseb/RyQml+pLHMYIuWPtDwsU97inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952111;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=59IDsp92D64RVQn6tA3YWlJoIrs0Jr75XUDsrqaucKI=;
	b=dnfoJocKlV1hiTynlNakLNzlyy6W0Lfn08S4mdfYU0JiQWxk8WxqqpXQ1PHd8LzkGZvE
	 +zA8m4LNBrkfW/ezbQ0x/+2VDyn1eLjGLW/a22USudnKXERkswkGmFATGrusiPC08WxCE
	 7YMz3ubytTBZuYf/XZcbujit8appozCHt8bPOib0fHEZukHF40Mf+YlPP18z/rwFt12nJ
	 xQWoTash5aQXLomNgC7fjweMWycdO5pWrUts1+6uJEUEY7/rBORiQz9ARvYayC/YJdZAj
	 zSpaj7xMPqOSMT6hWFohaewTJoaQ5/dfKVW8uvf943koNYXFcj8xiu9i6rhYgqaHNkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JoYeZEze;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F663606A687
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 15:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F663606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JoYeZEze
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797952112; x=1829488112;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=59IDsp92D64RVQn6tA3YWlJoIrs0Jr75XUDsrqaucKI=;
  b=JoYeZEzeQpdtMVPllHgh94+cwvyR1PkVQCH0UKjZFEgFrxGaKiU+oIL4
   QZtAtaEFA9x2T2j0+NzH6n8X7LrPvW4RFcqF6teB4jm3bsXlZie1PytFu
   +bdU3hk3GA/N/3VXHPASY2xITqUN1d+mMA/agsgY689XasihZjWETmzXF
   otf6L5IgfbaqS/53JaNLJXj1ljPmCdgK5V4+uMtPuvJnFm4y6gQKKCl0G
   qgo4UAc4vLVeAKl0qg0FUtYnNNN8yJeJFTHLIHaeKPkgmUFzd75Yzfo3m
   PNsPrQIk8RpgS9p1w5JT1AskaHDdW6rvCPdW/asx3mDwUMEgS0PbgcpBk
   w==;
X-CSE-ConnectionGUID: F6zsm9VKQJCuuhdkwcWAbw==
X-CSE-MsgGUID: VPOhw7u3RH6KCJNH277Cow==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7076559"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7076559"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:08:31 -0800
X-CSE-ConnectionGUID: 4C0SMuyfRw6IO1blsmrvxg==
X-CSE-MsgGUID: VvpCRkOTSticPH7ywmsqYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18780808"
Received: from zhaoliu1-desk.sh.intel.com (HELO localhost) ([10.112.226.173])
  by orviesa005.jf.intel.com with ESMTP; 22 Dec 2026 07:08:29 -0800
Date: Tue, 22 Dec 2026 23:08:28 +0800
From: Zhao Liu <zhao1.liu@intel.com>
To: Ben Cheatham <Benjamin.Cheatham@amd.com>
Cc: pbonzini@redhat.com, mtosatti@redhat.com, qemu-devel@nongnu.org,
	kvm@vger.kernel.org, shivansh.dhiman@amd.com, babu.moger@amd.com
Subject: Re: [PATCH 2/6] target/i386: Update RAPSIZE definition
Message-ID: <ayqSbHWAKo13siuO@intel.com>
References: <20261029195623.2209-1-Benjamin.Cheatham@amd.com>
 <20261029195623.2209-3-Benjamin.Cheatham@amd.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261029195623.2209-3-Benjamin.Cheatham@amd.com>

Hi Ben,

>  /*
> - * Return Address Predictor size. RapSize x 8 is the minimum number of
> - * CALL instructions software needs to execute to flush the RAP.
> + * Return Address Predictor size.

For bit-mask, I think it's better to clarify this is a mask, e.g, "Bit
Mask of Return Address Predictor size".

> + RapSize x Y is the minimum number of
> + * CALL instructions software needs to execute to flush the RAP, where
> + * Y is the value of CPUID_8000_0021.EBX[23:16].
>   */

I'm confused by this description. "RapSize x 8" seems correct because even
for Venice, its PPR (58264 Rev 0.50 - Nov 5, 2026, volume 1, page 136)
said:

  RapSize. Read-only. Reset: 08h. Return Address Predictor size. RapSize x
  8 is the minimum number of CALL instructions software needs to execute
  to flush the RAP. Note that the CALL instructions cannot be followed by
  RET instructions.

So RapSize can be 08h, and the original comment matches this spec. But APM
(24593, rev 3.46, volume 2, section 15.37.2) said:

  RapSize is always equal or greater than 32.

The two documents seem to conflict with each other. Am I missing
something?

And new comment itself seems inaccurate: "Y is the value of
CPUID_8000_0021.EBX[23:16]", but isn't CPUID_8000_0021.EBX[23:16] just
RapSize? In that case, RapSize × Y becomes RapSize × RapSize.

> -#define CPUID_8000_0021_EBX_RAPSIZE    (8U << 16)
> +#define CPUID_8000_0021_EBX_RAPSIZE    (0x00FF0000U)

It's better to name this as CPUID_8000_0021_EBX_RAPSIZE_MASK.

Thanks,
Zhao

