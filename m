Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485787;
	b=Smo7ve0VWTb3NFGOxrLNN7Px380s5c28W6EndhsXkCX/C7pM5DUyDNFCrCW45MZlaIWC
	 w5Vr0qcfS9PnyvBQLaAqQsh837+BsBFhqMK568ZlzUMSJjMqHpuVLcBzwKASxfchF8/jD
	 AnzKFt6pzed/JD8f2LsUGzsxolmM6LozMyxTds05ZPzP8fhXikQ7Z8s1Au+pApQ0oSgMY
	 Y+1JNsHlzNefMkYJI3Z/340h4oWEeg/qOg8Desz/KH9wfzL7GG3Yq529m88hNCR+rP64G
	 AJtaHgziu5ckKxcKutjDwdpwnv/P7C+zEF41y+BjqM8X/jqvNnJRV+NTK60fOjl+1fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485787;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7b4oDNfhGnogR/JSM9B2VPOdjKrPLZ2mwMJOsyTRXhA=;
	b=A/LwHx20wRqoxce8pYP9cTFzYtTnM5b7M1Qce2RLFwqomMAirHlb0XJKpKTh6l03amU7
	 XJH7T9O/e7cmtrVUZMNz90kZxv9+mSRB04+FcW3hLYLiSTiiJhNiTcS5Ha6ndCDaAmLAe
	 o4Hnr50KVAc81QdDmDE3zKcikNL9KwwW/Uf8TLYaLjmDehiAjPN18IwTam8JjgdZjyXa5
	 lqalHd+sxdoQkquCocsPrTINoXYFWfzJBtuRKp7JHMzJ+jCFRZ3UI8vCSZiY2sBbCjuEo
	 xHHVQBKHp+WalaHw+dxuKlqq4yRI5E1U64hEUUfg+jXCR8ROW8PgxJ5CJFcIcH3/IMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=FjIy9GEM;
	arc=none smtp.remote-ip=207.54.90.48
Received: from esa2.hc1455-7.c3s2.iphmx.com (esa2.hc1455-7.c3s2.iphmx.com [207.54.90.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3347C606A31D;
	Thu, 17 Dec 2026 05:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3347C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=FjIy9GEM
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797485787; x=1829021787;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1GXZw8pv1WMUzuHOD3Nr0ZifGIaFYGwq0PPIAKwwJOU=;
  b=FjIy9GEMbhFwiLxqASHX9W4FzDJ4rKI3CasBEIqaivL5vZPoKdHxOWkb
   eOSsS/sY/qN1bgpiX71ICnPnq64cCOQB4pyBQqn5QFbB4CnMRwciIW/2+
   TVut0mRrf9F4nlImGCvIUp81KRF1IgheC1D1XHzWJt8Hxgr7FiJ+tD1yM
   pR3wNPiQe4CScKuojMFQc8RqdbeiVEQGTNkHDL1vSF33DE5RU+Tit55yg
   D/UxGVxsCDkG6N934Xcloy8M4/052WeScbH36Oefkvos1asazwOwQ1Qzc
   djA73B7Y5BBBOGgcU4LyzVwYtRBJ62yjcV4fGW724/L5DtOiEA/rWPW3O
   Q==;
X-CSE-ConnectionGUID: AAHENhknSF6X6ZNL1IAsSA==
X-CSE-MsgGUID: m3rE9HuaSTCWxPxSiO4mMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="265760500"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="265760500"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa2.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:36:25 +0900
Received: from az2nlsmgm2.o.css.fujitsu.com (unknown [10.150.26.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 6AAAA42A308;
	Thu, 17 Dec 2026 05:36:24 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 2667F1C00CC0;
	Thu, 17 Dec 2026 05:36:24 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id C6E92826C99;
	Thu, 17 Dec 2026 05:36:15 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:36:10 +0900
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
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v8 01/12] KVM: arm64: Reject stage-2 access flag faults
 for protected VMs
Message-ID: <ayN0tPPxHtYEQ9Zm@FCCLS0092175.localdomain>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-2-steven.price@arm.com>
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
In-Reply-To: <20261216161749.161009-2-steven.price@arm.com>

On 12/16 16:17, Steven Price wrote:
> Protected VMs do not use stage-2 access flags. Reject an unexpected
> access flag fault before calling handle_access_fault(), which cannot
> make the mapping young for pKVM and would otherwise report the fault as
> handled.
> 
> This applies to both pKVM and CCA realms, so establish the common
> behavior before introducing realm stage-2 MMU operations.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> ---
> New patch for v8
> ---
>  arch/arm64/kvm/mmu.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..0607ee9dc5d2 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2562,6 +2562,11 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>  
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		/* Protected VMs have no stage-2 access flags. */
> +		if (WARN_ON_ONCE(kvm_vm_is_protected(kvm))) {
> +			ret = -EFAULT;
> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;
> -- 
> 2.43.0
> 
