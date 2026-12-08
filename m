Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691301;
	b=XSHeRAXZco9utguduSp2vhPplaQLIj/y74K3sOMouins6HmihG/92y9A9xLDUK+ENdyf
	 yKQqIn13sxdtNW9WbizCVjFOtwAfhq2Cozt7NIgq+yIs8nsx/Q7FDFZ0crcjBo23TzBhF
	 S9wXiF1Gs9m0ppzANBT9rRm7N3rQhZoA4l9LG0H9jSdVg7xnrb6TBci0cJCl4a8HrJqOK
	 WmvOOQk9PY4UIQWo2B2lxjG0tAbgLmCgrUXd8qwwV7CNtUQbu/rOYeVhGUxBdo1MV6CcP
	 pqBqditU0TLkRICwQSSoC1uwbwx//nlP4QKMTwVs35hQxifprqOz6eMEuZqJerP+hmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
	b=d1TdlCCX/FYwD954y7mE0UHxdlshmr2Jq81cLimmbfIvAxceSiNGePnV73YUXHOaHWzI
	 GgHOcBgn7+YGJ+h8Uoxm+fsX7cvsatB09Sc0vBl5EQZTUPaLTO93D3keSQFxFjiHKszcU
	 N1bKGhTHv1BQPeKulBuZ/M8+4fbEYvy3IJixfTjJMJ3PNXkp6dChI56Vo6naq/SOmpKek
	 /fpNznOsAPo1mD6pzNCL7ynVS293staVooFH0xuKlNdr/kZrcQmG30QVtQ4JCKfhUanHM
	 t6mEBEW2ltkPno3G3vOfv0jgq/w4/rrPsbUYxjru8Dtkuc/1SttlKFudaP8HK2LlxXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="Y7f/X/KW";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A110606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 00:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A110606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Y7f/X/KW
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94962d80d34so248078885a.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 16:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691299; x=1797296099; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=Y7f/X/KWrcZsI6ioAH0wk187j44Xpb7UQ0T/hMGw9anHbZC291d/ucb9nsO3qfotVg
         /uf6gDsUB7ISQkt3RmeFY6MyjONsS8YyR1NSvEmX8SejiHhaPMQERg8E0LGFJVTR4SwE
         5yyf5PFPwu7XIrAjraO2oCzOeG7JL8WHSzuz7C0RT+TlmFnFZUfkXoMrzxYlqnpXUG31
         qniRts4QAT6gRtvPYSxZ/ll0Nzi9TPy3y+j030PMmbDhVU8eppWBa70zX/y1miMupRRc
         ZF6dV5xRNnlZdxqpLpEs68pio3WZQ0YZxjdFHJy9gZbiSYnvs/Qn6Ar/vVe0wLTi6b6R
         c+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691299; x=1797296099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=BhE7xtjkOk+2Gpk9XzTuHCaJuN8ltzouvApEKtmcyB5z/tPDCb56Ytk5VXFowJyxkH
         RduQZLQszkq6aICOEZOKqc+rnmexSO+jXkB5LM+Yz/sTzm1qEXLRayZ4VPa5isIMpjOk
         5ubmkrRCdnI3bGH3bddIVc/2ZJR0HhRYixjaf6lPAgj/C1idlqEaTjakDFSJrLHByFIu
         WvWJ3QV+nibrT/Gqc5TphO6O8AxCz0GQOPBqF3Hg1953DieYa6ErYwwXuPFH62bO6VVv
         wqfpqGNK9c8Pxcfw41lEH5JnUMGdatROcXGmpuCz9grqe1SeQpnkjJbcQaGBTQk/3KOT
         sAlA==
X-Forwarded-Encrypted: i=1; AL+hErHx25AZb6sXhjecr2EtT72JWc6VFeiHzlMB1LKpeuh8E+df6cbQwBtQy9GqUI66zU62O6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IbGW22SPmkEXH7CAkOCA6JuWh5/y4HtirpqZpt3o3ndp4BvtC
	KRFgd4oVhWqVYB19JJZoonqD6jL7BeQyDnIohHT7Dl5o8285ogQfj3Wi7MZs+vevzns=
X-Gm-Gg: AZFdTZcER4Sj1l1CUweOHWXHfELg4pWRImIwwH99UcWCbmCzW7N3Qkx5FtpxXVN1IHv
	1t9x81tkfIWXv52mwI4QETZeQBeTtg78embAZpkoMe7QU/Zwjy6Q0iRV+7QfG/1Kfmj/wsbFgC9
	1VFAOsSJot+SuOgKnwfV4JZ2Fx59K7UXihD+gNl40ujTUmgRkILZIlWaJolUVAuXh92bYbP3w6+
	5G9Xtdy2B5OE0ZMrf2uoTAP4E9e2+G2s2gqz44WZ6jtZk4imnY214mAZ+xikJ71JLWQNiZxHNMJ
	0tKLbfNzZBS5rRl4DUHAMGNdYAAiJ1ypCVD0tK162uARE0m5uPA5kXFQruEoDAb2sXYAGuV8euU
	+PejoVuaNotjxa9UWe29YkF/6mvfNiBLPeleA5sBmJkRK9+0o1qGJm04cGFUDIA5HIvC9bjl5MH
	iaUuwIeW7+mikkf4/fuvIYTirVUteNcCg5JUf7pelzABf05AdIwvWDEpaELtjvgYoYy9oijNyhh
	vfvplax2BO3LsyqoZ2skKetGab2AYsWqC8bzW/3/NIFdgv8S7SQMcHV6nuV9wmcpWwQ/VrJfjaz
	5hXJZ6rR8yVbISWqUKyS8kqVzcVI1igIjlOMLsVaqjZJRe4FoV7x1rPJ1rw/Q4Z7L60CYWitVAp
	ZQoTRXi80dc2hwmCL0AOBFQjFq6eGHw==
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1883846685a.20.1796691299324;
        Mon, 07 Dec 2026 16:54:59 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm1048143485a.31.2026.12.07.16.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:54:58 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajTu-00000001k64-0Baw;
	Mon, 07 Dec 2026 20:54:58 -0400
Date: Mon, 7 Dec 2026 20:54:58 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <20261208005458.GR1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
 <20261204172102.GJ1074888@ziepe.ca>
 <yq5aqzfuzjn6.fsf@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5aqzfuzjn6.fsf@kernel.org>

On Sun, Dec 06, 2026 at 05:49:25PM +0530, Aneesh Kumar K.V wrote:
> Jason Gunthorpe <jgg@ziepe.ca> writes:
> 
> > On Fri, Dec 04, 2026 at 01:27:41PM +0530, Aneesh Kumar K.V wrote:
> >> Could we also avoid taking ctlv->registration_lock in ctlv_device_add()
> >> and ctlv_publish()? TSM drivers may call attestation_register() while
> >> holding their own locks. For CCA, registration holds pci_tsm_rwsem, so
> >> taking registration_lock here introduces this dependency:
> >> 
> >>     pci_tsm_rwsem -> ctlv->registration_lock
> >> 
> >> CTLV operations hold registration_lock while invoking callbacks, and
> >> those callbacks may need to acquire pci_tsm_rwsem, creating the reverse
> >> dependency.
> >> 
> >> I think we should preserve this lock ordering:
> >> 
> >>     ctlv->registration_lock -> pci_tsm_rwsem
> >> 
> >> and avoid taking registration_lock during ctlv_publish() and
> >> ctlv_device_add().
> >
> > That doesn't seem like tsm is using its locks right. Lets not create
> > another rtnl_lock :\
> >
> 
> 
> I have been reworking the TSM locking. The simplified scheme removes
> pci_tsm_rwsem and separates association lookup from operation state:
> 
>   - pci_dev::tsm_lock protects lookup/replacement of pci_dev::tsm and
>     taking an association reference.
> 
>   - pci_tsm::lock is a per-association mutex protecting connection and
>     session state, including disconnecting and the usage counts.
> 
>   - arm_rmm_pdev::lock protects the firmware PDEV state and shared
>     communication buffers.
> 
> Connect still holds pci_tsm::lock while running the backend connect
> callback and registering attestation. This serializes connect against
> disconnect and operations on the newly installed association.
> Attestation registration calls attestation_register(), which in turn
> calls ctlv_device_add() and ctlv_publish().
> 
> Later, SPDM start, evidence acceptance, and end run with
> ctlv::registration_lock held for read. For the CCA host, these take:
> 
>     ctlv::registration_lock (read)
>       -> attestation_dev::lock
>         -> pci_tsm::lock
>           -> arm_rmm_pdev::lock
> 
> pci_tsm::lock is needed here to serialize session transitions against
> disconnect. In particular, start must check the connection state and
> take a connection_users reference under that mutex.

This seems like it is duplicating the attestation_dev lock? Why do you
need another lock?

The SPDM session is owned by attestation, not by tsm.

If you disconnect, eg remove the tsm then you remove attestation and
its locks will ensure it is done right.

If you want to defer creating, or destroy the RMM's pdev then that
should be alock inside armm_rmm_pdev's memory which is only allocated
once when creating the attestation driver.

Jason
