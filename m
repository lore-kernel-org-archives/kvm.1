Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006657;
	b=AhfpRhnFgJMDG2PLiNPBZHRVk3ztVQhts0QSEtf3e+vfjjbio8BN7VMZ9k4P+CTBLBPk
	 AL1afvN/tGKSq+MPVHA1nF8IYtYt5RGTqc8xHevZyRLi/4JMxFyDZb663UfyHep0Qo7CN
	 iMNrjBK3Ts5b0Gxq/6E6I6n1dHV6r8lDPztHtgqWB0SOgb9POZeDGK1Ju0MX2w//0PQp0
	 IRTx+oml4xzfOzF32yIWJ5o8pTPOJz8v6UnuHHP7LmU18RYumlCbMVcVsohS5F4RgZXLM
	 cKt4UWXbr+I+jai03vuI5Y34wWtZOe0JlZtaYSdN9zoaoDBhz2N/cT52SZfu0/e1TTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006657;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=vSYHNiTT1ApHTJugLagCMn6uYfFq/oQEk8hzjiK2C2Y=;
	b=eaxf1fDo9dl+sFKN38N3jhCxynZlEv+L818gfkIiyBd+WfOoAhvKi+38sR06T8rcq1DV
	 RIWMxn+/gu7Z3rkKygDM5A5k8CxrSoW3MOip21JY3OSG+VFpLF58T+kThm3VCfPHMpdA1
	 GI/5xJnPaVoVs+cbIjg32Wx1pgndA5fbE1n9amsGEDx+56v+Od6hN0w3Uui1OY86MuDJs
	 5U7J0lolncdjdjXDosQNv1x652+Mkb1zvtlxyazljOVJJGyFiGZ+fzTljBS5tlFO64Ivf
	 l1IqjKN6M/EhP01PxpYgtzx69+CMc2/O4xUG4ciJ5zkVQLOLSH4GlyN37Y/IdvIEJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RK7qEiJR;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50A1606A33F
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 06:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50A1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RK7qEiJR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798006657; x=1829542657;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=vSYHNiTT1ApHTJugLagCMn6uYfFq/oQEk8hzjiK2C2Y=;
  b=RK7qEiJRwh+3sKi9StJdwWZ5hxhzyOKQX5WKr8rDlr5PpLEQAKO4lU+K
   FuIXBp4OY4dZqdAHUY+EIaRgJ5eXgUPEnmvKNJcMqX8niZTwWTHDtNuY+
   K9OmdLjZN4qCJWClef7UG3FcW+mcQYODAaq76a8dHqmquccuGudW4m7vY
   9yqZqE9VArCvAgTuJokRSIn3hla8EFSYo0ZGn1yxBAuj8+tBq1LpO6bXs
   LOcoRcLH15H3DPP8hE0WAnVik1I6rVkRmsNocME13h/bIpZv3NXCJ61EA
   mhhUvOrg6SIHS3QpliAba6g8QnsNc2ZG8BFVKrk7omIw8TxojpRk7JP63
   g==;
X-CSE-ConnectionGUID: +NaygfvTQGK0C1GdQkKIWw==
X-CSE-MsgGUID: pNWEK/52Q5meGZTVQiAHFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7004574"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7004574"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 22:17:36 -0800
X-CSE-ConnectionGUID: n2GMDUz2TCSod5/oOaJI0A==
X-CSE-MsgGUID: 35frExg/TnupZy9+FZtajw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19307646"
Received: from zhaoliu1-desk.sh.intel.com (HELO localhost) ([10.112.226.173])
  by orviesa002.jf.intel.com with ESMTP; 22 Dec 2026 22:17:31 -0800
Date: Wed, 23 Dec 2026 14:17:30 +0800
From: Zhao Liu <zhao1.liu@intel.com>
To: Ben Cheatham <Benjamin.Cheatham@amd.com>
Cc: pbonzini@redhat.com, mtosatti@redhat.com, qemu-devel@nongnu.org,
	kvm@vger.kernel.org, shivansh.dhiman@amd.com, babu.moger@amd.com,
	Amit Shah <amit.shah@amd.com>
Subject: Re: [PATCH 3/6] target/i386: Add getting RAPSIZE for ERAPS enabled
 guests
Message-ID: <aytnep2aCjxAA9Wn@intel.com>
References: <20261029195623.2209-1-Benjamin.Cheatham@amd.com>
 <20261029195623.2209-4-Benjamin.Cheatham@amd.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=gb2312
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261029195623.2209-4-Benjamin.Cheatham@amd.com>

Hi Ben,

> diff --git a/target/i386/cpu.c b/target/i386/cpu.c
> index 3ece2e8b279f..8805657f01de 100644
> --- a/target/i386/cpu.c
> +++ b/target/i386/cpu.c
> @@ -9300,7 +9300,13 @@ void cpu_x86_cpuid(CPUX86State *env, uint32_t index, uint32_t count,
>      case 0x80000021:
>          *eax = *ebx = *ecx = *edx = 0;
>          *eax = env->features[FEAT_8000_0021_EAX];
> -        *ebx = env->features[FEAT_8000_0021_EBX];
> +
> +        if (kvm_enabled() && (*eax & CPUID_8000_0021_EAX_ERAPS)) {
> +            *ebx |=
> +              kvm_arch_get_supported_cpuid(cs->kvm_state, index, count, R_EBX) &
> +              CPUID_8000_0021_EBX_RAPSIZE;
> +        }

I think ideally we should avoid checking for specific accel in the
general code path as much as possible. Instead, it's better to use
x86_cpu_get_supported_cpuid().

The previous patch says the RAPSIZE value "may change in the
future". So if RapSize can differ between CPUs, I don't think we can
just pass the host's value to the guest unconditionally. To keep
the guest's CPUID (and behavior) the same before and after migration,
we'd have to pin RapSize explicitly, e.g. with a property like
avx10-version.

Furthermore, if we do pin the RAPSIZE, what should happen when the
guest's RapSize and the new host's RapSize don't match after migration?

Is there a case we must reject? For example, must guest RapSize be >= host
RapSize, and refuse otherwise? I couldn't find anything about this in
th commit message or docs. What the hardware actually requires should be
clarified for migration.

Different RAPSIZE values will clearly introduce complexity. I¡¯m not
sure if existing products already support different RAPSIZE values, or
if this is just a "future" issue. If it¡¯s the latter, then IMO hard-coding
a fixed value is a straightforward and clean solution. :)

Thanks,
Zhao

>          *ecx = env->features[FEAT_8000_0021_ECX];
>          break;
>      case 0x80000022:
> -- 
> 2.53.0
> 
