Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210745;
	b=Iqj9XPM0md6QE1vF1wSNEuoRq8ZDzI2rY0ST9AwCwc8J2h9WLl1O8g24I/znwVuXiDYv
	 JzjMRrvb80JWuqqMw9GqlPj39RJJtVfkELSZRgdXVzZ9psCH5/lNyflaoCEgv7+2VGtGT
	 MunePS86b8v4J9v1NVRX34KEvHUWXsekvgIhrvFCt7z001BXq6LPLcYGr7348POO7Xmzb
	 FIDTy5FBO1Hdp997J0fQtlGT7ZNWQux+zHzAw2CmiHc30dOYB3wsy6mS/ME+ywlq5U0O9
	 Oxtaw226Lmf4K8Exlzo73q0rxH6Un5FFLOaxlOM83NrJTih94mEXOpQuJBcFzPk6TqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BfophsFleQt5CjhAU5xLHGBd7Pyu/cqEwS8nh4eHFo8=;
	b=T18cEKkfeH127xakr4qaYRi4aKNlOhhGceT0oAQtCNcG5YsPTT47e2CYEky+3owHU586
	 LKSlphulxfQazPYODBS1RqZGU5OlVuSn+C/2x/HeX1Apdn+g0MpagpUSw7cvj2BvCDi0c
	 QeLlWc5Z7BZJ4rp69fbPEEsOehb/iFnq8y653s+Sms4zb5Y2DNu/PnHCObW4Q/r+AW525
	 TjmHHsktDDf/X14Jbjctjt+RrApkh19Kkg5TUsmnPaOVTa8fu/lWkrfKYSm95cBR2bfsZ
	 Q9DpkYb8Wv/bvHBmP2nbknLUfhK2wyAoKao8N91KGnx2NgQYuMNL9rR1v8uz3kfeS2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=pY1ddbTO;
	arc=none smtp.remote-ip=139.138.36.223
Received: from esa9.hc1455-7.c3s2.iphmx.com (esa9.hc1455-7.c3s2.iphmx.com [139.138.36.223])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1CD606A327;
	Mon, 14 Dec 2026 01:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1CD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=pY1ddbTO
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797210744; x=1828746744;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ECtg+pSn1y2PyzEapStvgT5Qi0io3QI1fcEadPJ5e3I=;
  b=pY1ddbTO0svVhKny/vrYNSAdfBzsLDppPjUw4wu/7ZkkMj+QWZPyNwJg
   E0hlInoM7r7toBa0VtJz9ZaB4cMsZPqpt15K+gxGjN/V9F4bVlm9krqmg
   EeO0fQkohc+H2zs33/UThw+i+6UVfgI35wR1na/eLinP37MMCH2VdLlp1
   dbYxmZViYCStsOfxOnw+MQv7GP1qSuEJBp4uPrK32eCV+A16oYZzY/m0i
   bWv0uO7dzP8jjMBBf7bB8mxETz6yp7MUR7Pjdz1oxgxLqpJl3If8dA2dK
   +fWOPvAJkNvdxs/M+eGWrDDRwpzSLQkvlAhJTpZQd8bQXPlIkqGPTKvBT
   A==;
X-CSE-ConnectionGUID: kxUn6X4tTRu4Ml2SxVhfTA==
X-CSE-MsgGUID: Z2rsKjfhQKO08nfJ89JOPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="252840507"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="252840507"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa9.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:12:16 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 264A0C01AED;
	Mon, 14 Dec 2026 01:12:16 +0000 (UTC)
Received: from az2uksmom1.o.css.fujitsu.com (unknown [10.151.22.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id DADEF1800263;
	Mon, 14 Dec 2026 01:12:15 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom1.o.css.fujitsu.com (Postfix) with SMTP id 1471618001EC;
	Mon, 14 Dec 2026 01:12:06 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:12:06 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Message-ID: <ax9CKfjyCwJQ0Ihu@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-9-steven.price@arm.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210110722.31693-9-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
> supporting private memory. This also enables gmem_in_place_conversion
> for arm64. Guest_memfd slots are therefore marked gmem-only even for
> non-Realm VMs, but non-Realm private-memory requests fail the VM check.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> 
> ---
> Changes since v4:
> - Split private-memory capability advertisement from Realm memslot checks.
> ---
>  arch/arm64/include/asm/kvm_host.h | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 3ddeddfacd06..55673d08e3eb 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -1607,6 +1607,8 @@ struct kvm *kvm_arch_alloc_vm(void);
>  
>  #define kvm_vm_is_realm(kvm)		((kvm)->arch.vm_flavor == VM_REALM)
>  
> +#define kvm_arch_has_private_mem(kvm) kvm_vm_is_realm(kvm)
> +
>  #define kvm_has_mte(kvm)					\
>  	(system_supports_mte() &&				\
>  	 test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))
> -- 
> 2.43.0
> 
