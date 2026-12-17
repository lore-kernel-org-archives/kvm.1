Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512192;
	b=Lls+Qj67Wa8PI1Jfs35VQKkAQ9CZBQ6ywbOEwKKaUbRFDfdU1v2TW6he663srwYMRMOY
	 pN/hIAOKoUUmdSW6zjEn7fk2yxXIzD790D66nGJGIfAmTGk/T0R8yf7AvWaNqgqHS21A+
	 adHT44V+iCSAorSe4b85kRHVJOSIVTp/l7cINAoHdggwh75zk/XRv+wT3p3eKL+ftRYYP
	 vXgHgp2oNoKvW8fbRmCQ8ZLRYUXEHrOJLUC8V3tveQ+oSIHM8esGPR5bVpVAdP6Btn1yo
	 cUUD1RxMb7Eou8XsON3TgGze8gyOKS30iTFpyVWxxU6GAkVnQrJvx/Bbmvwj8bfwhDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GtJoOxvwA/8yogMm2thY6gjK8ITV8jRJVuvyfwyterQ=;
	b=tWUjupdT3NOBmRSgzErKUyeygLrR9OQWd+YWluwZEGFW4qj/zNqsre4WToJDmeCe2/n0
	 /QqU63/1z8+WhX6KvaIhSG45N0u/VVr88injDR0CyCXu7hkTxEBzp7X7x96EWrLfDcU/I
	 X0zFsBzWmYb1/cS9tjuXUTb9dOlcZTV7UElFf1jy8nmy+MG/sPDOMYThU7QL4kFdA8vzQ
	 xN7Qt8waJFcUifjCKLmqSEx6X6mHjnaC597pN5hcTDyZ3Y+Chh2psBvytAlKkgJcd67Jx
	 2XBKhtLIfRcvW/VUESfGpYUY+TE6VDWIIiCEwWk9eLZaDhJKG2SodETgO269nbcENRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=N4c8zS5e;
	arc=none smtp.remote-ip=139.138.36.225
Received: from esa10.hc1455-7.c3s2.iphmx.com (esa10.hc1455-7.c3s2.iphmx.com [139.138.36.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725C8606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 12:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=N4c8zS5e
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797512191; x=1829048191;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+F+EixSBAxDEIjmQNKfhh0VZkIOOK/tkKuFy44+t3GM=;
  b=N4c8zS5emBwrzoW1Mc6gBKiil2ijlGt8EpYxwNGbkrjYh/GQoDQ+eVN5
   fbycexBdAvNFM16a9X+X2HMq3PWslBUrJqkDWOiDo6GR6ktuqWRMb9tCr
   ZlNLBrqUWSLGvZ+kzYU/z1gKasY4yyS2QDG2S2Ay7szqLb17CIMOBQyQq
   tQMTDsIgkHC0qTKjcss55URCLssBVKcJPGfaWYvB+h1y5LVRJlcEcAwHa
   Ir6Yjnx/1lW+sIhUrKXfdL4HX8nsoH/EvvO1W0XCzO6TDmGxocmdF61zn
   ktZox9oaWt0Ddj2DT5Z8zgKP0eyJvNrTEcSCCNTZmUIBUKPQXyRHgv0ad
   g==;
X-CSE-ConnectionGUID: u6uQS0cATbmIDmPmWHqU2Q==
X-CSE-MsgGUID: qRWf4sK2R2SZFYggMIam0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="252005492"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="252005492"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa10.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 21:56:23 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id BC9B61C1C70A
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 12:56:23 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 75B5818002D1
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 12:56:23 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id 588D9821731;
	Thu, 17 Dec 2026 12:56:20 +0000 (UTC)
Date: Thu, 17 Dec 2026 21:56:08 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Steven Price <steven.price@arm.com>, sashiko-reviews@lists.linux.dev, 
	kvm@vger.kernel.org, kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <ayPbbNw7ZxseK0xc@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
 <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
 <axtMARp_JffnfwSk@FCCLS0092175.localdomain>
 <978a0435-9b68-4b83-b9b1-689b4b508dcd@arm.com>
 <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
 <9091b366-b5ba-4ded-916c-b9e2e86b176b@arm.com>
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
In-Reply-To: <9091b366-b5ba-4ded-916c-b9e2e86b176b@arm.com>

On 12/17 12:21, Suzuki K Poulose wrote:
> Hi Kohei
> [...]
> > > > 
> > > > I didn't see RMI_RTT_DATA_MAP return an error for that IPA range.
> > > > 
> > > > However, realm_map_protected() explicitly handles RMI_SUCCESS with
> > > > out_top == ipa by setting ret = -EAGAIN and jumping to err_undelegate.
> > > 
> > > There are two things here :
> > > 
> > > 1. RMM must not return out_top == ipa if there already exists a mapping, it
> > > should report the ranges that it matched.
> > > 
> > > 2. Lets say the first CPU succeeded in the Granule delegate and is in
> > > the DATA_MAP. Since we use the write lock for faults, only one should
> > > proceed with the DATA_MAP and complete it before the lock is released.
> > > So, definitely the second CPU must not see the partial progress and
> > > hit a RMI_BLOCKED or RMI_BUSY. So the second CPU must observe GRAN_DATA
> > > like you said, but the RMM must behave as (1).
> > 
> > I agree with (2).
> > 
> > On (1), I agree that out_top must advance once the RMM has matched the
> > entry. But TF-RMM checks for a pending IRQ **before** checking whether the
> > first leaf entry matches the requested PA, so it can return RMI_SUCCESS
> > with out_top == ipa even if the mapping already exists. My log doesn't
> > show out_top, so I can't confirm that this was the path taken.
> 
> Just an update on this one. We had a discussion on this w.r.t the RMM
> spec angle and confirmed that the behavior of the tf-RMM needs to be
> fixed. i.e., tf-RMM must return RMI_BUSY instead of RMI_SUCCESS, when
> it yields without making any "meaningful progress".
> 
> Section B4.2 RMI command return codes (RMM-v2.0-beta4) :
> 
> "
> The command failed to make progress, for an IMPDEF reason.
> The reason for the lack of progress may be temporary, and may be resolved
> without requiring any action to be taken by the Host.
> The command did not result in any changes of system state.
> "
> 
> Steven has addressed this in the series, but wanted to update you
> on the RMM behavioral change.

Understood. Thanks for the update!

Thanks,
Kohei
