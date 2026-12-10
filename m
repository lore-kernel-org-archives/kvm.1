Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878261;
	b=zJblTa6D8y2qOB2/jHj7OqkEkuUHoTMBbg9MCbx0/OCN4cqy9kbKAUBHkqaGlXl08vuF
	 qQzx7E9oVt0D36J9DWtvtYPwdCv1/9gFWjbf4OBoIyKTnHQW2G5kV890f0wQs3vFAkOvE
	 vw9pJRoonY14E/wGDADVjacvbGEAlwSk+GXCcfm8YL5Y5DIfbcePgeRZghUpeoHklYWAy
	 nN8N3deKWFOo+gVJ82ROdOkfs9WnnbvDKRvSv/kbk9LA5QaW+spg+cPGQty6DG8DYGXrV
	 Img9NHGD3xG694DYvxZmiXOHcp/qI6n3TiQj40fp2IUmroc7j5Q6uig4kg2GMQTN1nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pIXLPxn5HajxidEOMY1Gt+x3yGTPdjI/po3vPH4Gb5I=;
	b=MuCxq8D6Lfx+kklMX3Fi7ZFh0hndyDCWrRPJvPGpjh2SCt2LIjOR/nKHrbMbee9XAB2P
	 GVOjH4URkoVkVmUiXYuVRndXeTT2FrCom/vP1sWyJBwexYsqW8Bli6vMIXykobQPUsKax
	 biRCCO48RIJZyoheEZtwmoLbRHpSwsnQnZpgJbKMnzXfLeJYt8zDmsl1vx5305oQ0q9wF
	 1/zKQRz2MsUw8EQKHWig6q40aQO389PGEWeobQ3Av/RTXlHo9nrGzRpDOY73rRHBVvWXg
	 ffsbLzGF8UgSGSV2eZSUoUmCKFn/VFlsNWIoBlMTTWHSX4NHk6DWFagAPN53qFl744Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=mLVJ5Gq7;
	arc=none smtp.remote-ip=139.138.36.223
Received: from esa9.hc1455-7.c3s2.iphmx.com (esa9.hc1455-7.c3s2.iphmx.com [139.138.36.223])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1C0606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 04:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=mLVJ5Gq7
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796878261; x=1828414261;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xLmrszLNi+oRCXlAD8TXsAXXyFW/3iLwrUxUXCSx3DQ=;
  b=mLVJ5Gq70RuXVeruOMUdh6WlqEj9753MCwomhGe5FYkfGWDGwPJpB66j
   nIsvm+u2fpmzLdxG+787zawqmLm+q4Q/VUXbwsQLVp4fQbsXz2dhxw6gH
   m9Na2Lcw6qcyDlL9+lLeXN2G3If6BVeWym71jVjKTfIbHZXvxRkkh6oIo
   K1Qe4Tt2lmUz9SUJ2hd+0+TMxlWR9DUJyCrfspmx+IMqIxy0ZVZDv2zVu
   g5gIgNsccdD0C200U+XQHAaZeftfIq3MuLYNqlcX9XP0+YVD4qzFrtDxg
   GGHRUS4QdCBEc3Jj+6h8GEGCRyFvkVAk4jhjw6uxjcGE4i9p2b2DHPSjW
   g==;
X-CSE-ConnectionGUID: xInG5SfORFSKLLjTNkcU7g==
X-CSE-MsgGUID: AnhPIW1kQeqimVeI/esj6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="252448408"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="252448408"
Received: from gmgwnl01.global.fujitsu.com (HELO mgmgwnl01.global.fujitsu.com) ([52.143.17.124])
  by esa9.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 13:50:59 +0900
Received: from az2nlsmgm2.o.css.fujitsu.com (unknown [10.150.26.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mgmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 84DAD5C39
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 04:50:59 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 40EBD1C0028B
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 04:50:59 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id 02B4A1001757;
	Thu, 10 Dec 2026 04:50:53 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:50:51 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: berrange@redhat.com, kchamart@redhat.com, 
	pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org, mst@redhat.com, cohuck@redhat.com, 
	pbonzini@redhat.com, eblake@redhat.com, armbru@redhat.com, 
	lorenzo.pieralisi@linaro.org, gshan@redhat.com, michael.roth@amd.com, qemu-devel@nongnu.org, 
	qemu-arm@nongnu.org, kvm@vger.kernel.org
Subject: Re: [PATCH v7 14/24] target/arm/cpu: Don't adjust virtual counter
 for Realms
Message-ID: <axouo0DNujlCJTQ5@FCCLS0092175.localdomain>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
 <20261209201627.358877-15-mathieu.poirier@linaro.org>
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
In-Reply-To: <20261209201627.358877-15-mathieu.poirier@linaro.org>

Hi Mathieu,

On 12/09 14:16, Mathieu Poirier wrote:
> [...]
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index 572d0e294b1c..a292e6e96f87 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -584,7 +584,22 @@ static bool kvm_no_adjvtime_get(Object *obj, Error **errp)
>  
>  static void kvm_no_adjvtime_set(Object *obj, bool value, Error **errp)
>  {
> -    ARM_CPU(obj)->kvm_adjvtime = !value;
> +    MachineState *ms = MACHINE(qdev_get_machine());
> +
> +    if (!ms->cgs) {
> +        ARM_CPU(obj)->kvm_adjvtime = !value;
> +    }
> +
> +    /*
> +     * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM, no need
> +     * to take care of it.
> +     */
> +    if (!value) {

Should this be else if (!value)? As written, setting kvm-no-adjvtime=off
without CGS enables the adjustment but still reports that it is being
disabled.

Thanks,
Kohei

> +        error_report("Adjustement of the virtual counter is "
> +                     "incompatible with '--object rme-guest', disabling.");
> +    }
> +
> +    return;
>  }
