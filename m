Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909844;
	b=gq3xKdfo1ZXkp3NfnCHBlvwa7V46muFAtcbTmVOhZRfwKkoaJWNgsDyTXjvSGjpQzUjw
	 JZv5Dlq1Mez5XfnmjsRYQ2iRCt1ekq7SGIbq/3OV6pA3+PYGDx8D6BwT+hJ4n/eWJTujf
	 KGUcZYTlNH0OIrcMdqWCH35XX5BcyFUyYaIOItExAv3vp+GTbxYOcEAToeODgMEblymGv
	 5jgh+R/0IsnItMuKT6qWi4J3CPskVINQLsiT/Zrqoqh8ShxCQ63/xk9U5lum5dUPr6rEC
	 6Z0+cfQV4XdHXcOgzJ5kTXJtbd+Pug/PkfkdEKQW+QH2A1AwVatzrvflJKhySqxFHdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vLeM6Q4y+wKaiMm06Kiufszfh2NqM8bjRgzJK8Yc38k=;
	b=nh7YwsFU3wj5nVsd+c/PiKHDX6ekD4AANrxOdcM0rsINpFZLejnQA9JpQZ8GnS9eNaa6
	 WxFBJkGSQ+nDl3pFN2CScvNczvQ+XOBDUKVPaYV9pAypiOhgsYyIAcn7EUIHa0BohR/p+
	 LLgl0vbvMY8tRNEWKKvTcolOOg7cmU42nH9//nBfJFZEGDeS/DsJaK1rAUV0PgKjEbr6+
	 5vq1GflfvMx6GSAcpOWFMSGT94CNbjBPOIw32JgcCbshGc4SNEJdweW1ueazMhALJ40fm
	 S7dHAKHvgL4bPOi+3jHLCwBQ7hg5T0FBWBZWK4s0zvsY1QvVKypYYXDnNCv7ENgrnwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=SlRWoYs9;
	arc=none smtp.remote-ip=139.138.36.223
Received: from esa9.hc1455-7.c3s2.iphmx.com (esa9.hc1455-7.c3s2.iphmx.com [139.138.36.223])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388C1606A325;
	Thu, 10 Dec 2026 13:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388C1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=SlRWoYs9
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796909843; x=1828445843;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lzcMGhZDvqbA/VbW/fFtjkDowS09U/4wMqpna0KJ4MA=;
  b=SlRWoYs9Kl6dJstVkw+u5MHqGnZIkPcwr+zOTHlVNPQyo2sWnIOFCEJB
   SPMoFiw+gbOsFPjZm6TQz44hkC4BdF6nVRi2gZ/QYWCOF/I3+cNZL9zeG
   fL9lHCACmSs5dAS0M4lgFff8z+7aG0KyHPGcCCGnyLHCCindnJ5FddoSR
   7cB2MwyyTjWFj73/zO/9BIWtm2Q6r7Ko73BZcvW1a/ox8C1EB9BZswhAM
   WTqDepHVL56P+rdk8sOI5/YNYZaPe0X/+v4vXTSVklPw+3wmzUHe9c6o+
   XwabXkRnmtxLHcYjDGEHCh+32mZWMYTZK0D3ak6V9+DxKCa2T8uzI0wCw
   Q==;
X-CSE-ConnectionGUID: DFB0IlVbQzejz52SDb+J5Q==
X-CSE-MsgGUID: 70lqZttYQPmWI0/NtjvjPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="252513016"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="252513016"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa9.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:37:15 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 98492C023F0;
	Thu, 10 Dec 2026 13:37:15 +0000 (UTC)
Received: from az2nlsmom3.fujitsu.com (unknown [10.150.26.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id 5508A140060B;
	Thu, 10 Dec 2026 13:37:15 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2nlsmom3.fujitsu.com (Postfix) with SMTP id C7BCA101BB44;
	Thu, 10 Dec 2026 13:37:06 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:37:05 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 02/11] KVM: arm64: Pass range filter to
 stage2_unmap_range
Message-ID: <axqqzbV58WD5HCTg@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-3-steven.price@arm.com>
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
In-Reply-To: <20261210110722.31693-3-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> With the introduction of private memory support, we need to handle
> invalidation requests with filters for a given type. Pass the range
> filter down to the stage-2 unmap operation.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>
