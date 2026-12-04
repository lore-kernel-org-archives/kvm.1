Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390526;
	b=HdLKSNQo92pj9ggn9HNdDBniGjivm5PyHc1EFlbCYCFZNEPD2lHvo2TW/SiUTb2JMGLx
	 FurfQ+rvMGWe0IuVg/SGtMVFOVcARvWWeDCGK2uMmjitCdDqlHusMM5H4qsWv0FdDtdG/
	 g7K3djUW0ofpj8TZODtBPluDdSNMXBdhPbvVc7CnHgMMVVYH6M5ahth2owmxcbu3oTkJK
	 6rB3+vBxLaW+yKXymg7CgAJoVOKlE56E1vLaTVrSPFbn67iOh7pvsmdccHxLT91ME02vZ
	 51chBOW/9frSq4qohxPoJzFLSLO4VwiV44f6OCyYbA9pg2JBhkoaBGhY5LfV751Qg1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390526;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
	b=szb1M39DLbKoqfptyQNvM9NLatD7Ku6UxAwUdjBsS7+C23vt8ZYi1OQQvMlNeQvAEsDq
	 tNE0cUvRGy6sVbs3hD5CW9+V78XYWFviBWH5BHYys0xwlYXDNfxIeYTzBZn9m5buQWpHq
	 H9bnhf2ISJMIUZlXm5f7n6DIfNq8NcTz8NdOX9KMxK1CyR8Hpfsr6a6Dt5S0IKkO9v+Gu
	 jJv6lNea87G+Q6DJ/2sqLxMASBEXqqKSH1o8xBuCJOgEKlZ43qK/LL3BrGEGkA1Ed5sO/
	 IXiazN1eDkvoWfw/IZZVpeIPkzzYK35juv0O8PVJtbNZd+yUz612MeOs1qKpkT6hrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ScvwkPum;
	arc=none smtp.remote-ip=95.215.58.226
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D72606A330
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 13:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D72606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ScvwkPum
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796390524; v=1; x=1796995324;
 b=ScvwkPumu1ahAULF/DGT6zGq5tNo99kEHRDmfp5F3dmIBqGlRliUDcWsXHfwJjp7Y+6N/bbe
 uFsil+ca2CDvkiTfAy+Xgin1YxwPn/W0PISi9gFRyV9OrW0UC57QOc4kOV4u6wuc4gid/2B7ltA
 t+jnTdfUCUZlX9JSqfGgUoZA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6a259d614bc6d79a;
	Fri, 04 Dec 2026 13:22:04 +0000
X-Mizu-Trace-ID: 6a259d614bc6d79a
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so6199e87.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 05:22:02 -0800 (PST)
X-Gm-Message-State: APuU4Z9d57KEsScq/4GxECSBP36hmU9VkNVLUvkhyen/84CxZlU4AHsi
	Y5G1UBsTtPT5EW3i1GcvNFNyHvybjVKv3/68G98d/ZC9OJ4BjDJAWDSLYdWYMvIXeTEZ+pcBA1F
	z0fkSIJZKpcppKKY4o85dcfMwouAktdwaqOqTJZTG
X-Received: by 2002:a05:6512:39d4:b0:5c3:6c15:d7b3 with SMTP id
 2adb3069b0e04-5c38536ac5dmr46010e87.7.1796390522128; Fri, 04 Dec 2026
 05:22:02 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204115725.45272-1-steven.price@arm.com> <20261204115725.45272-10-steven.price@arm.com>
In-Reply-To: <20261204115725.45272-10-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:21:25 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
X-Gm-Features: Aa3M54oH8VtvBwKQZcvEzvgndMYxUCYPMNjP6GMoYf7GuRTt2RujEIOe_OfRxpA
Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
Subject: Re: [PATCH v6 09/11] KVM: arm64: Select protected VM behaviour by VM flavour
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 11:58, Steven Price <steven.price@arm.com> wrote:
>
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
>
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
