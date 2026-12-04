Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.37.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401847;
	b=r9MDliQRC/rP8OtXP29da9VwbH2DuuobSfv2HPIZwWsghe0SqCoYojivpIRuOHJauWP7
	 IeBm8Mp/FCsNsVNaiExpZ6ETiFzmx8CH1L3ZAxXfolg5WkKZvAaDNQ80OMrZDxwJpPQaK
	 wu05qtuawxjVfmoLEkmu+TYfHIJExfxPw6mASbFLXMtL33nmMMtLJrb98vbGg3CNxkMti
	 LhfbQzemzvrfZsmJk9P7kfLsK7OqQ6jHwUwiUibqxLkm33pZpXMVZ7ZtD8lWBWFK0d8mZ
	 /oJrOOf4EFq5k9vyPiUYiBWS3GgijrG2V1Ux/3FHAd+OoWX4NEEJ94ruIl9JsdVx3dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401847;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UqgY/S/CII1hYd7eTHXkxoUDpPi6QdSqNRpJEbDwAmI=;
	b=xq7BIq9OoRoN9soa3NaykeDRqujCM3z0SolxZdD9sF4MC/i+u5pBHRuQOrpjVpX7UfHY
	 VP0uv/Jt/+SfXT11D/Vh+gDjS5e2Xnir/4A7Ak5ZbisODf7WQgMUXrL6oaqillah4UtTn
	 n3zNaAD7s5yUq6KDZ8fQ3XZ7v6A+0VTtq98dGfKNipaU3EQtCqPKOgBiPwH4IYTMAJSqV
	 Bu1lmWkee8fHBRk6GZPbosTFCpUUd6vQS3oEMD+qO0+cf41a7pSV89DZX4AeDP2yjfmmx
	 G99EEAEV0llV4XFLD4VP8URo0grtlYPxEtqlRdmu79AsFzqZiGvoHwJGBND/5S1lHSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Kdym1gtu;
	arc=none smtp.remote-ip=139.138.37.100
Received: from esa12.hc1455-7.c3s2.iphmx.com (esa12.hc1455-7.c3s2.iphmx.com [139.138.37.100])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02A6606A32C;
	Fri,  4 Dec 2026 16:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Kdym1gtu
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796401847; x=1827937847;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=O9VCqfnqp1KR49/0ycSlL/UoyB79FAbUzfF8e5jGYow=;
  b=Kdym1gtuwqWoC/II7QLprH4M7qGTMR8p6rTFl6lUmIBGDqIaW8Kx/BH1
   s8DMfiXSSr0xScQ3eBs7CCHmkybSUgwGQI1f0ytnO+/o6AEKgEgPPcZbm
   oOLkIrUwztvBvOvmRKD5tgiSUzIjewysfQO/h8KEy+gNuzfy3zonXaGPi
   gt023HEJWkfiuLwSNYZ1RpelhJYBtbbFJTJrhf/Jdb5B2wLRhyP4j3lhM
   DJlA18v/G+dhsdTiYZxt9HOjfB4eyVOuz8brlV0Bk4M3/GHdbUqTQlNkt
   YGVYciAyqYExzwPfnywsTtyH4/XNKBXkaHj7QCt48NswPzHaF5l9Dl7zq
   g==;
X-CSE-ConnectionGUID: MOE0jlHlSLG3giNqVK60FA==
X-CSE-MsgGUID: dwtEjjFeTVqpyso5rVgJmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="242004326"
X-IronPort-AV: E=Sophos;i="6.29,78,1794841200"; 
   d="scan'208";a="242004326"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa12.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:30:39 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 3847CC01ACA;
	Fri,  4 Dec 2026 16:30:39 +0000 (UTC)
Received: from az2uksmom2.o.css.fujitsu.com (unknown [10.151.22.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id E13E6140060C;
	Fri,  4 Dec 2026 16:30:38 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.23.61])
	by az2uksmom2.o.css.fujitsu.com (Postfix) with SMTP id 2319B14063A9;
	Fri,  4 Dec 2026 16:30:30 +0000 (UTC)
Date: Sat, 5 Dec 2026 01:30:22 +0900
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
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <axLnQQFSSNMOM03U@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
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
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>

On 12/04 11:57, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

Hi Steve,

As usual, I've tested the v6 integration branch on our FUJITSU-MONAKA
hardware and confirmed that a Realm VM booted successfully. I also
tested it by building the Linux kernel inside the VM. No issues observed
so far.

For the series:
Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei
