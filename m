Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211216;
	b=norVaznIuU8XFTmIunLi1cz/1pedak75tfJjKjN1Snmx1Iu914fnjbSGELstQBsVep2c
	 9E9fhQ7TkBcp813LU8CzHSXQ+FgnVu8bTc2I4jhRPM7N+q4MHaPELun9UrHnTdt6ncQDV
	 Q509OsCXcHWdnP0b4VZWNEkonNgzPp0KlOEyLVpKbpjhAamxlz7eXlqMQyUdvOGIIdCG2
	 G5IViG4bYUZ+KGBocjZLSTLs208MvTosahXTDDzdeXmXYe07BX0w7oZDT2nqOz96x0C/0
	 V77jgUpdwId08rxyO5THxRaI4WdgSc4KoHvxqreDT1LhgvNEXHHU76uH+en7D49Y8tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211216;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yaJgBrpUrLI1QAHwcmrMo6nwJx7kNpmjOkxorGVm0EQ=;
	b=QpXXJzZrD99Ueb3GaiotxlC3avW2fAqXhFjGyY+W8RcCOnNmgLcdghqVDIxeA+PXt6A/
	 CCM/SbNeKgTUFAgSC648m1fKakUhi39H/rTW7g6KxDAFxSlFygFCzSwuIqeHNMFVRGxH6
	 aWa3Wnoo8nKFpz7kFrp3I1kbmd2QzppxC7Pfr3OVawkJB+dFHLk0ctkktr2N9LPpsSBT/
	 FLWO6jrp81PLngIyKTSJEPU+P0Bh3I5rla/dokkBuQ74yotzd7I2YTo4YaViZl/3m+sjH
	 SkGt9AEMDDki3Mfc9xgaDZf5qYKWbo1v0wT011lK1mmKEjs/0NoQA9J4DU/Tbpf+MSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=LCAGLB7l;
	arc=none smtp.remote-ip=139.138.61.252
Received: from esa7.hc1455-7.c3s2.iphmx.com (esa7.hc1455-7.c3s2.iphmx.com [139.138.61.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D177E606A327;
	Mon, 14 Dec 2026 01:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D177E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=LCAGLB7l
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797211225; x=1828747225;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kDDs/V4gwwkQ4PEf1CQ6+Lsvme4z2i1BZsEUmb8Yhxk=;
  b=LCAGLB7lVn78bU9AcLdP0LqemUQIpQGgkiigDbvnHF2jiSTZXxL8qv8U
   S/6O/Qdlzb9S6RWolYWm/59Q1m53/hm0ReiCUgsOwZexgPPoJP0WInqV9
   yKBqrg3EcpQj5zRhEjr35EFulnfmJi1VZrrfx8HsB+QXC2s3AYhFUVV8n
   hSod2J+slLxBDA8QYtIv3OFRmihXg7jfvCNYShe5A32WvMb/m7ITNWxHV
   6ksmhLfKfLT+Mk6Kdvk8+3ghGx/CjKNnPQEJt/6n94rp5tKIV5C0G1Vm3
   DyBCPIyECImWoHv2wJI4WywDXcAwMJeNYdhz7Z7JJsizEeZcpjUKiwE2u
   w==;
X-CSE-ConnectionGUID: Tubt3wrXRVmmiZeiqrlFGA==
X-CSE-MsgGUID: wl1bcJcYRO+XKBILei3sLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="244174249"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="244174249"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa7.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:20:17 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 46208820707;
	Mon, 14 Dec 2026 01:20:08 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id EE888140038F;
	Mon, 14 Dec 2026 01:20:07 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id 3E8D840432F;
	Mon, 14 Dec 2026 01:20:00 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:20:00 +0900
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
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v7 09/11] KVM: arm64: Select protected VM behaviour by VM
 flavour
Message-ID: <ax9EKn4DaFH1Rh_u@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-10-steven.price@arm.com>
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
In-Reply-To: <20261210110722.31693-10-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
> 
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> 
> ---
> Changes since v5:
> - New patch: select the fault lock, cache, pre-fault policy and
>   stage-2 debugfs visibility by VM flavour.
> ---
>  arch/arm64/include/asm/kvm_host.h | 4 ++--
>  arch/arm64/include/asm/kvm_mmu.h  | 4 ++--
>  arch/arm64/kvm/mmu.c              | 4 ++--
>  arch/arm64/kvm/ptdump.c           | 4 ++--
>  4 files changed, 8 insertions(+), 8 deletions(-)
