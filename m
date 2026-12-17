Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484696;
	b=dTiN77XFwqF2ZP3tlA1/XrAwjWMeuKuzmAbdRYDRGBILUXPUV5bcyLmI6BRcS+/c5B4O
	 ShAA31wvU71ggYBcBygFi6KydxP0toqNXaZwSxsMl6b8ugSnuHRALmuWs1qrc79je7Aoi
	 X+Kj41gY++Uu3TKrvnNqClm4S/+Eh8xx1HOU+Lhx+YOp+44dINEeplOVj6sW4IjtyCYiV
	 dS1+tV460DfQJF2rZZ55yPIfsrtENe+iFf5srAyNQMKcJnV2wRh1gyWn/WfrKGSXBZpbw
	 0CjvF6AqDT5GAdmmjdL4Tr+L5cyOzSs70uGtjUw+DUL68D0S2ks4Yc4B8ex+N3yaJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484696;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8gviesKU9AEXe8MzITfIphdh8ZOHR/G/UKTV+SxAQ7I=;
	b=ZAtyu9BpvBfIBDohw+iMrM3LfsSoCmEVfqbOWBm9jp9O8idINQB3WQb56kKX905Ub4ES
	 cMu+K6uKMshtXRe87JSF/2PHtBdnK0YXpFNrm56g+4j8OnyM5m4sY0m9t2H7UUU7v7Nqz
	 x769KTzBie6LXI591bSAutx6iEBQYlItVk9vncsDIYZqi007F6P7vwMxMjdhYN/7ZrzGp
	 Xvw6t7m/JNFJ+9ueH4U8gTZh0Ta7VGeuPw8uciyTc8/ImfkgdR+Kqy5P1P/QZG2LEckoY
	 6iy0CLqGDjKkFWR9G2s4AOG3vjt7h7mQwIomwk05Y+cnYTOuwwz7K12/W39fj8CTuRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=GRpHhSdw;
	arc=none smtp.remote-ip=207.54.90.49
Received: from esa3.hc1455-7.c3s2.iphmx.com (esa3.hc1455-7.c3s2.iphmx.com [207.54.90.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E8C606A31D;
	Thu, 17 Dec 2026 05:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=GRpHhSdw
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797484706; x=1829020706;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vNA+tNaK/XAm6xXtjYi0BEgaIudXbgdu5mF+6gC5TCU=;
  b=GRpHhSdwf5i/O3NPglF0kLLPLYWcH++iunbPwe9IBfGXeCYwdQbyPD53
   cyiZb1IaTjrIfFwXWJuAxlXmMG219QZkpr5OODaZ+Y1P5Dj+MqbsiaWfp
   rWg9KJBiLPWblzzyH1Byi9JeaVNlIKI7lh5heYom0ta84te/7ZeYCcICc
   uNxYRLUmDC5UKSQ3DFobZf1Q8cSctozm3L0VYYD0BBqX2cF79p2XPIBp9
   wSmnUzzerWl/Ul9dwdPPZNp43bUyWOv0O1OxYVzucZiu/U4WZYxRUSmIl
   tAZPD5aLqQSH1rxMYUQXzULdYBGD+BSvqyMbsqX6BFetC+rG8nBOLPvZJ
   Q==;
X-CSE-ConnectionGUID: 1wQBY4XCR1aSsfCJ1qcIcg==
X-CSE-MsgGUID: 1GbwDA+nR/uNejXmph/cHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="265693909"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="265693909"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa3.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:18:23 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 1BA55C023D8;
	Thu, 17 Dec 2026 05:18:13 +0000 (UTC)
Received: from az2nlsmom2.o.css.fujitsu.com (unknown [10.150.26.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id CF2EB1400619;
	Thu, 17 Dec 2026 05:18:12 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom2.o.css.fujitsu.com (Postfix) with SMTP id 559641800D6D;
	Thu, 17 Dec 2026 05:18:03 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:17:58 +0900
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
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <ayNvXadIuzzLMNSP@FCCLS0092175.localdomain>
References: <20261216161749.161009-1-steven.price@arm.com>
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
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>

On 12/16 16:17, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Because of the changes to the teardown paths I
> haven't kept the Tested-by tags and I'd appreciate it if you could double
> check everything still works.
> 
> The first patch is new and rejects unexpected stage-2 access-flag faults
> for both pKVM and CCA Realms. The remaining patches introduce internal
> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
> RTT mapping and invalidation helpers.  Realm memslots are restricted to
> the lower half of the IPA space because the protected and shared halves
> alias each other. The final patch connects the helpers to KVM's stage-2
> MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

Hi Steve, thanks for updating the series.

I tested the v8 integration branch, booted Realm VMs, and ran some
workloads inside them on our real hardware. I haven't encountered any
issues so far.

For the series:
Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei
