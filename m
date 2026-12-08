Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698007;
	b=Ib0aeX6PhFHCq5Fmaxr6GhXuL6iOTCRF/3lxB9nON4eHZRtRmYQvYtv9aSh9EGM3GJ5N
	 Hb5v/lOF6dLz67BfiYa/a8s4FPOmhRSQjMeGxHlRElRE2HxpdfpssFkkSPgnyIPGlIqIk
	 Eh+++p/94oyNYo1L9cOSH9uQtWb7JhugzTv2z0XxN3T19R1KEnMEzGhZNYkALJcOglBYP
	 jPoK3sOpcMEQbCX6OEtzy287PrgPaBh1hxltcARIV+XQWwHKXk1xbZqurDUM9wA5fkv2s
	 KtyMMwOkqWdCzAhwZs+g9UqEsjVpiUzWIId8ZSbD80wWwI18nRV9FVcbazRzXYCs+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698007;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eCGKrLfxQYn3zH+/9l1wDkAnmETVgWxJhhQKZLUdVqI=;
	b=bLJ/aCGtfz8GurHdGeFY0qHW4PG4jehobr4KDu0Oqyn7SWzzLo17qlpVsGE3AyuKA9EI
	 OthlAZqpNpsa3TVQw1MFtpfnzczLgs2sOx14jSON/CkNN+lvYNBXBkVWtxiR/8r3H+c/g
	 uDJv/TnJyGuV8lrcZCJeexEUcgfPyGg4byEQ6FRJA5K9UJe2UC8wvaZ2Ds+NQyaZBi/eX
	 6iLjzbWmzrPWlGr7HazHCqGKqxCej9SBggrC88wsqZFM6b5WjES/cvZAUv7R7fO0qld3q
	 BD0dCDTFYZZejZ6QuUg8u5fHD1rnFXqkbM2ud/h9wCpl0GNFBJwbQvvziTSqQ2GPKSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=KbpCmbuh;
	arc=none smtp.remote-ip=139.138.61.252
Received: from esa7.hc1455-7.c3s2.iphmx.com (esa7.hc1455-7.c3s2.iphmx.com [139.138.61.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C3E606A31D;
	Tue,  8 Dec 2026 02:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=KbpCmbuh
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796698006; x=1828234006;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fXlHOy+DBuQjEjZiMk6fdzWx38zlmgpmYAJwNlzFBEk=;
  b=KbpCmbuhQSr5QycYS6plQLNH7qXosm5UQSwsLGsKDQ8eHyBIufrrzaaD
   rSTH1jJ+V0IU6LS4WSwCrrAN8ofz5sefpi4ro8GJOLwJOPiZh+asdlB+w
   OA4n3l89cm6ed6IHfNSQKOgnV+L7ke5qRRlAkIowDaF5W6zLxCPLzee1h
   02hUICEZLycItlEtzJYin/tsY/1lhzjMqfoub6vRdRluduThZHTNx4zzY
   ciKrs1kCYnjGqxvUIe3iNwsJJO92cykhhuaK+P6pmsKoIwDijbpIxEevN
   razFUKkfD803ANq21cyjm2uwnY4MpFWzHI1Aiaq7E/szQ09WHx457CplB
   w==;
X-CSE-ConnectionGUID: xaQwVIZdQ62xj7eibRM4ZQ==
X-CSE-MsgGUID: 2tf88y/lRAmdDlxZM0AG9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="243468218"
X-IronPort-AV: E=Sophos;i="6.29,85,1794841200"; 
   d="scan'208";a="243468218"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa7.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:46:38 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id E5B531C000BA;
	Tue,  8 Dec 2026 02:46:38 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id 9C77510000CA;
	Tue,  8 Dec 2026 02:46:38 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.100.101])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id 530FC10003C7;
	Tue,  8 Dec 2026 02:46:28 +0000 (UTC)
Date: Tue, 8 Dec 2026 11:46:26 +0900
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
Subject: Re: [PATCH v6 03/11] KVM: arm64: Dispatch stage-2 destruction by VM
 flavor
Message-ID: <axdvHI-nRQyfRiu7@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-4-steven.price@arm.com>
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
In-Reply-To: <20261204115725.45272-4-steven.price@arm.com>

On 12/04 11:57, Steven Price wrote:
> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Steven Price <steven.price@arm.com>
> 

It looks good to me.

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> [...]

Thanks,
Kohei
