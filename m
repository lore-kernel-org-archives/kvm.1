Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.139.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819601;
	b=veSOogGyQWxj5E1ffReJCnjbPX8XKIpuPQqgsjK+JbTQjyRADqXi9bbbbOyZM3gRI0gp
	 IlsSXBSFquz555hWCtwSI+MPjTMwELSlL5ddwoTFwSecDvJh3hyYw7HLvPJeQTgqUDMis
	 exhYCPIAVHINVbWvxofJxM7Fd3KnI0UVDRrR6tcKXZMcZS8ODHQAexLF9hLtVw3n89igh
	 0MmwwMdsNHNWdTlX39zuycJ/VWzGZlrSW0OLieNi1FMYB9yKKOPZzWb4Hb7ME8Lt2KjRt
	 oOBh4sw2bX5nG/EKZ+St2M9H4hSX3lLprfqMfLh83psmfklAOElIse3c+arqeC30SSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nHBRtFkILyLJr7NqINz3XQ8qXd8mm2jmGYo5miTQkQA=;
	b=ZKwixqgAr1bxdcri58LhhmeIu7NowY/20aI4bz9UHXTrPUZ+zicfLi8UGHdDWuvQ1bvy
	 j2CtEBF2MmK/vOUEOgyKCnqgYmC/QPUxisHpRQd6qitoqdqiEJqvxJJsLDN1n4qRUJCHX
	 vY7uoFNvooYVR8DJ5oa4Z64uZbK3HI16qkqRFrLcr5GEoxyu0/DQPPO9wSpCe/ZdVgnOk
	 ljgRcPa8SsVW3bcDIkVTdy6eYJH1WxytTd1BAE3jhITZP4ajACSeQ7np1K0RHTfAJh02N
	 tNbW+rIDM8pZz1AgO1fYpR6kXMqdX/gNB1SIjU9VVym8awW6qhS+lc4Qjm0QwD7zDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=dZO+xY86;
	arc=none smtp.remote-ip=68.232.139.139
Received: from esa6.hc1455-7.c3s2.iphmx.com (esa6.hc1455-7.c3s2.iphmx.com [68.232.139.139])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A9A606A32D;
	Wed,  9 Dec 2026 12:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=dZO+xY86
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796819600; x=1828355600;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6MC+IprF6TLzjsqEG+R5Sq265S3FjfMQS9azYSdYvgs=;
  b=dZO+xY86R+ZxfUnPPBnPleDolFjbEBEfR3fw5U4ZPMv7o76sXAM3XsyE
   mKAJCDfwTfahFxDj60lpcx3S9U5eI+HQB0MgG9zYVQOadDaUKrvnlk5u6
   D8TXBGqMk/Y8yi1iIFy9CvWFhpvJXQ/UYDob9arkJ4oDw3FSzIIZdso1R
   bwxlRlrhaWoQ7bfyMxxlKVc72E+7vX1mHzaTz78pxSWUDwwwLtiZwVN/Y
   JRVaKCsnLN27jgTHsOTCX0Ve2ifvUigdQch9bRLu9yOs+F117gNrmOClw
   Je+aID0qwYZlAPOLMuAw+mwUWm3+fU+5AuPWvP08fTm2Kp00xuUjuuDne
   g==;
X-CSE-ConnectionGUID: BcXujpTWRdybUgSPe8+cEg==
X-CSE-MsgGUID: n1AUaPQKR/iI/2MHWIq2Sg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="268959802"
X-IronPort-AV: E=Sophos;i="6.29,87,1794841200"; 
   d="scan'208";a="268959802"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa6.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:33:12 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id AD1D1C01ADC;
	Wed,  9 Dec 2026 12:33:12 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 69738180027D;
	Wed,  9 Dec 2026 12:33:12 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.226.149])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id 57A6A82309E;
	Wed,  9 Dec 2026 12:32:59 +0000 (UTC)
Date: Wed, 9 Dec 2026 21:32:51 +0900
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
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Message-ID: <axlJEd0B7noxTOX0@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-5-steven.price@arm.com>
 <axd1ixjHudReH9Pm@FCCLS0092175.localdomain>
 <18b7e6a5-00c3-4ebc-a336-4005ca8a227f@arm.com>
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
In-Reply-To: <18b7e6a5-00c3-4ebc-a336-4005ca8a227f@arm.com>

On 12/09 12:21, Steven Price wrote:
> [...]
> >> +void kvm_destroy_realm(struct kvm *kvm)
> >> +{
> >> +	struct realm *realm = &kvm->arch.realm;
> >> +	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
> >> +
> >> +	if (!kvm_realm_is_created(kvm))
> >> +		goto out_free_sro;
> >> +
> >> +	kvm_set_realm_state(kvm, REALM_STATE_DYING);
> >> +
> >> +	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
> >> +		goto out_free_sro;
> >> +
> >> +	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
> >> +		goto out_free_sro;
> >> +	rmi_free_delegated_page(realm->rd_phys);
> >> +
> >> +	if (WARN_ON(rmi_undelegate_range(kvm->arch.mmu.pgd_phys,
> >> +					 pgd_size)))
> >> +		goto out_free_sro;
> >> +
> >> +	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
> >> +
> >> +out_free_sro:
> >> +	kfree(realm->sro);
> >> +	realm->sro = NULL;
> >> +}
> > 
> > Hi Steve,
> > 
> > Maybe it's not an issue, but I don't understand the meaning of
> > REALM_STATE_DEAD here.
> > 
> > What does it mean here?
> >  1. rmi_realm_destroy() succeeded
> >  2. Both the RD and root RTT pages were undelegated (and the RD was
> >     also freed)
> 
> So it's intended to mean that the Realm (RD) will not be used by KVM.
> The comment in the enum is misleading because it implies that the data
> has been freed which isn't necessarily the case. I'll update that.

Thanks for the clarification.

> 
> > From the previous patch, I understand it means "Realm has been
> > destroyed", but I'm not sure what exactly "Realm" refers to here.
> > 
> > An RD undelegation failure still allows the transition to DEAD, while a
> > root RTT undelegation failure leaves the state in DYING. Is that
> > distinction intentional?
> 
> Not specifically, although undelegation failure means that the teardown
> hasn't completed. There isn't much functional difference between the two
> states DEAD and DYING - mostly it provides an indication of incomplete
> teardown which can be handy for debugging, but has no functional effect.

Understood. The patch looks good to me, so:

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei
