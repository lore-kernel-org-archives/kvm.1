Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911263;
	b=YbEwphYCpmKWl1vQTkj/r8UHnm6GUZArCXOT4xJVigWsZsfg1Hcf8lnItwm1UAiOMImh
	 vXJzusOUne4Dobg/GszKWO3qgP6lWFtze7oUkk8R2L8UCw9Th0TTV2uC365zIYKzrO1GE
	 +Ptjb+UPBfkuyI3e/nwwdFLzVDBl1pTMteaa+T+PC2NRHXTEDx4rQerx/TKcUePYviaa5
	 /xp0fvebZxihIhNJ6W22YFKz9U1C5nntqkWvsTyxWzRQurEyqXhMi4ocZ8q5CpSInb96M
	 ZafAsN70e1xFF23hL9v3umHGGoK8VGtWFHLiaKjcmbh4908fxhUSGIp1ZBwDq6ogkrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911263;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lOzyvmlKLv7LTYskEqOyY7oxWXd4Z71iZefIJajJVNs=;
	b=cHm4QKRiDjTYgPs3/k4oi79riMcQkNENOBI84EIPq6OEGyfKwvxqikxcuPROd6JaVNZE
	 fkggJSJtzXrkYg8rqeBRmey/HIhqkeyf5PpSpwcGxbjl5brESXE+L3Eeu/scDAC2Z2k06
	 YeGNNbUd8KEOvpYbUuyyfNMi7WCPlsvEz1LB0jbUR8mlinOl06Fkfdc8IN/WPog4tbphT
	 JEL9dszjOgLVF/NjJYaxlMWWVF8KEZfxhYzLGUPQ9/peIfQTRt0v98D/7LZi7IaON/1WW
	 Rk/7ffUrqjdfkixbxV0VQmpVfqsY8Xgs2Ceie0snjL2jQ+jqmf2tN1N2VILOLBJz0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=cOd+OUEi;
	arc=none smtp.remote-ip=139.138.61.253
Received: from esa8.hc1455-7.c3s2.iphmx.com (esa8.hc1455-7.c3s2.iphmx.com [139.138.61.253])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689E7606A31D;
	Thu, 10 Dec 2026 14:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=cOd+OUEi
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796911262; x=1828447262;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Yhp9gcKChAN6sv9iEIbBxkIP10gDXHwSjQcZoadfmuI=;
  b=cOd+OUEiwV8tQdQTQgUmAtWGjm5FSF6MrE0uzEVD3R6f/TwqG+du7AI/
   /oZJJKsxTN3Vsmi/7G+4jV15b/jLLIqSman+Gs12f6vvzgK3Mgvl7N/zk
   KXS0PRjuY/4nfAg4jaonAo6o/LLg+e2npJegFYATOAYAth/0UdpzQYM5d
   DIbykJlENpq7eMwIslHgwRRcHj25bDs86MbWuQegs4KWOu2uOhrnSvh/i
   C74L/RHe5/kgCn18UNwqJpxeXg1jcsW5Zm4Tdd2offcdpzFeju4tW2dj8
   r3I2CaPUfde1ESwoHiQ8lWvN1rVUjkpV3EUQoTy8/rnXmUe1iiKLVkwfw
   Q==;
X-CSE-ConnectionGUID: NVA/t6c4S9e6wJSPHqhFVA==
X-CSE-MsgGUID: QBXrz/ITS8Sb4EJd33/xcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="252927622"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="252927622"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:00:55 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 717111C1C737;
	Thu, 10 Dec 2026 14:00:55 +0000 (UTC)
Received: from az2nlsmom4.fujitsu.com (unknown [10.150.26.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id 2EC291400606;
	Thu, 10 Dec 2026 14:00:55 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2nlsmom4.fujitsu.com (Postfix) with SMTP id D7D7D2005D13;
	Thu, 10 Dec 2026 14:00:46 +0000 (UTC)
Date: Thu, 10 Dec 2026 23:00:45 +0900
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
Subject: Re: [PATCH v7 07/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
Message-ID: <axqwRv-Ahg7d5Xmo@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-8-steven.price@arm.com>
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
In-Reply-To: <20261210110722.31693-8-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> The upper half of a Realm's IPA space aliases its lower, protected half.
> Restrict memslots to the lower half so a memslot cannot be created in
> the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to pKVM.
> Protected VMs, including Realms, continue to reject dirty logging and
> read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>
