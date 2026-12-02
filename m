Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186744;
	b=H4OL5ODqQnJnM0U4sZ9fbuI+/JUnuS/q+qGU9ILl6uFVo0FK+MRxJ2OWAJqd7mcOP+MX
	 DmeStWTzcPwU3VwzPgdj0eoxH+JLs1UrGZRwQs3Zy8bqqbCuo/8p9XuZYwbWkvOG5UZjr
	 xNeVPWmAw/7c7aDan0vcLg9z1OPC2XMLAMyLDYcJAFnNDkycI2vh5a01K59DbtM/ze8UL
	 35UPkuo7FC8fNSsYZGfhb2IL6vu56aU5CxBMQdwr1KE93HmPhKTdHZu6is6PAjq6xG58b
	 MSiDHDiHZkwJxx6dOXumpFfT3BAFEYSDJ8F33JxHSa5WOCwjeXU5OBaKjNiDqekEPsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186744;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rCUsgw0n8r2jjnAi+qmNUE26vY0kHKW+BQybsuAMs+I=;
	b=lA6UiXqb7VnPxFM3OYUFQc/T5eE7dd+6PdzmO2YGW35Q7p+AVVb2mGLvax2Y426chTfn
	 fzjS//QlPdG/WB0ya9SY21TXDDUcceIURS9fZwOwLpTY2MPnLpuRCNrpjxjMS+nk8jYml
	 wRVS9RtJp+BCHNQJ0EAWB55LJ3lt8lpgGHi9Sf1L5k1ZDhAtcYEmX1qwjbflTclb12Uq3
	 3Eih8Q4LOd960KH2DbXPzZZ89kKeZkZsdg5/r3PZn39C5Es/6RamcLXKBwrQn5lY2bKSt
	 b2ObGTAjlC1DqQN0ybeYB1kPLWK9afzMpchK/I0OT8wkuA4a0XowRKwfOyZTifybeCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Yf9EjtNL;
	arc=none smtp.remote-ip=139.138.61.253
Received: from esa8.hc1455-7.c3s2.iphmx.com (esa8.hc1455-7.c3s2.iphmx.com [139.138.61.253])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE692606A322;
	Wed,  2 Dec 2026 04:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE692606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Yf9EjtNL
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796186742; x=1827722742;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=2CCLcXc+oc2RNp/jpz67z5fyOgoobi4Xf3mFHIFIKco=;
  b=Yf9EjtNLqzLn3/Ft2a7pfSEDlrhczWmabxa+bCCaXl2+nMrgnnVmZt10
   5Q80KOWfWdeJa8/YDMVi2F3euLZd9b3P8ZWiQryQ/HNI7GHz56zJqtXLp
   ePCdWkOi4YS2yFbrVVX953NOp/am0hHj0HyCC7595Fxv6T3KQGtAa0jR9
   cvsHUUDa+U2yAKXQeU5apBNbIxm1kH+bHYRF4ycVAth+ixrtIQ94JGvZE
   pLn7ofnTAKT1HPizGGgRrv+/mTCj6ZbHFuLLPSvnCSypJwR77OON1MwDi
   z0TujdtqDkYTknDnFAQw+tkv/7uBTczQSC9h7241Qiq5BE0+L4BR9wZWn
   Q==;
X-CSE-ConnectionGUID: /97gwTkSQZaP1X/gXgfiIw==
X-CSE-MsgGUID: To0wbyJrQIStsj3F8cOkQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="251879389"
X-IronPort-AV: E=Sophos;i="6.27,246,1786978800"; 
   d="scan'208";a="251879389"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:45:34 +0900
Received: from az2uksmgm1.o.css.fujitsu.com (unknown [10.151.22.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id BE16EC023FD;
	Wed,  2 Dec 2026 04:45:34 +0000 (UTC)
Received: from az2uksmom2.o.css.fujitsu.com (unknown [10.151.22.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id 7EC3A8D828A;
	Wed,  2 Dec 2026 04:45:34 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.229.201])
	by az2uksmom2.o.css.fujitsu.com (Postfix) with SMTP id 863191400F30;
	Wed,  2 Dec 2026 04:45:22 +0000 (UTC)
Date: Wed, 2 Dec 2026 13:45:22 +0900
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
Subject: Re: [PATCH v5 00/11] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <aw-gmEGDyoOgs5ek@FCCLS0092175.localdomain>
References: <20261130142534.219108-1-steven.price@arm.com>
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
In-Reply-To: <20261130142534.219108-1-steven.price@arm.com>

On 11/30 14:25, Steven Price wrote:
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

I've tested the v5 integration branch on our real hardware, and I
haven't seen any issues so far.

For the series:
Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

I'd also like to review the series if time permits, but unfortunately
I've only had enough bandwidth for testing so far :D
