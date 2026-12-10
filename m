Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911608;
	b=fFXT4i7WfKuBbrn+3+6Tc+7EozdrQU0ODocubp80GmzlIJNQATGBBy64uRLZ71V2wsUf
	 Ig/UWba5TIAFI8iuUIYs1wZWH5Ctw+M3+zZMo8A/0u8X7CeymrU5iODG6V7BSeDIVsLdl
	 HtbzKdL0UpPXBH/raGJGkltks80gb8NVoj4pp38CVjzy2c/9gsNpiq4Gp9KYHK5Q5xvXn
	 FCfsudvybMyYFiJ+aHiyjM6/MagDaW08PS7IvbMPDbNYi7zq/gCNxhJ6RA1Nf69Hpr7t5
	 j2QbiDaSRDAoux7afWRgfGnVn9H3zxc2aeOYzoVWGGPd63yA7GjBDJbCnACIiISV43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911608;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EdqbTUnNiJC2vMBPwC+fQtY8gPVV0H4WzTFFVclSnEM=;
	b=yxSSDKGw7AXwKyCdN5qy1o5TVpADBTf5RGEzwOMFnYLtmmR2vc9Ih7xtO+LoBo4k0P6e
	 g79kqDZV6l3UqGyP4sX3HABA/qYYMBnTB2AT96LQTVm4U8W64pYzh9syIX4oYtxrVjzg+
	 s/72guci7jYk/HGgbjEKVDSFzqM4iEoCmjcVR3DWHMaSU+8I3UyxkfPS+eFLHXoNKUupR
	 h3AzM+tAz5/wTbmySK+iLrkQiPvaeuwuwDvrUwPUE/1pO19B8R0Fpi2sr1MwmF5/4fpNh
	 Jr7zyRdfGPfX+FZS4RAZKWO2RFWP3Faxv2b/GyvZPw5XYAoz/SDGbhXZxgiXcRLmQtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Rs5ruCbM;
	arc=none smtp.remote-ip=207.54.90.49
Received: from esa3.hc1455-7.c3s2.iphmx.com (esa3.hc1455-7.c3s2.iphmx.com [207.54.90.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD8C606A31A;
	Thu, 10 Dec 2026 14:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Rs5ruCbM
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796911607; x=1828447607;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GOGzRGPvbJSEHwayRMX2dCCn2ILRPDmSs6q4Y+jM09A=;
  b=Rs5ruCbM4yWsDrmEtY7C4T8U5EQRfEXdnHz+PbjCWxfNdJPRQ/qPZ22x
   iXjGRbrsU043sHyUcRzUBhZS7D2f9aIEmmtLhJ4jLU+Js/SeytLnZuy/k
   RyXPzYORW8ZhptzJoSR0EEt398d25++cfqRGH41GUeZt+Ovm6CajgVcXu
   NqNV6DYwaYqCxzZ47wnD2Uz0RDGgHECe0I3s7K/r09Wm1exgyWzLbCi+8
   Xa/AcSgvGWL7JeGq/nfOKhoErIH45JotqaVYCDsYXFbkncI/Riiqdq/6c
   kBnGJzYGkm9bJKoSUKdtnYW+h5nFTHNJJqUTMqq7Bj3OW5fzMrlvPbGuU
   w==;
X-CSE-ConnectionGUID: gI26xn4CQ5GDSL8ikwYIAA==
X-CSE-MsgGUID: tlEJWhFFQJaYO8lu4VAQuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="264881204"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="264881204"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa3.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:06:40 +0900
Received: from az2nlsmgm2.o.css.fujitsu.com (unknown [10.150.26.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 6756142A315;
	Thu, 10 Dec 2026 14:06:40 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 2011F1C000DF;
	Thu, 10 Dec 2026 14:06:40 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id A0E6040808A;
	Thu, 10 Dec 2026 14:06:32 +0000 (UTC)
Date: Thu, 10 Dec 2026 23:06:31 +0900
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
Subject: Re: [PATCH v7 00/11] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <axqwuB9sCdoLbkP9@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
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
In-Reply-To: <20261210110722.31693-1-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Although the changes are relatively minor this time, I
> haven't kept the Tested-by tags as I'd appreciate it if you could double
> check everything still works.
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

Hi Steven,

I tested this series on FUJITSU-MONAKA, booted Realm VMs, and ran some
workloads inside them.

Other than the issue I reported in the following link, I haven't
encountered any other issues so far.
https://lore.kernel.org/all/axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain/

Thanks,
Kohei
