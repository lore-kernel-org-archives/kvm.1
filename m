Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620125;
	b=cyikwqn6pZzXRDdDylDsOIiwu7GVMTW9XbGpKrDWl7Z3ny1t1eUYg3wSgz3bIqgOhLTj
	 R8b/DVGi189dPLknLSYZ0wpH4SqoEUYt/qV3RCH9xte9EgXKgZqW+8IDiBsGMa958zZw1
	 Js4UtxU5WUtnqyICSJa4dhfX4V8fjmPsh2c6I9Baqp1ovfgvOpjQyG+xwf0Zak/nnqBD3
	 5XdxiCoGsWAiopizit275s5e4DiDjJQemOyqO8WaKBdbehUsDFpeN3bnCBOXysdy7MnVG
	 ky1h/bsb8WmXL9+sR7/qeFosjIQL9T2ll6asu/N9/qkeO8W8tyRsEspSQTCYaai922g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620125;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PlD2h1f8nO0ySwSnd6p/+VXojyvverpM47DMli3yjno=;
	b=xkKEPKlUMqggeZ9MMXrUER0d4HdD3xLYkZKpob+yKoJ7lKf/CIa1Spa3XPUKtwynb9s+
	 r2EbCdMzBaqb9aMCZwEMMQCQbUYqvlzeyHAZVho/E0kcrKpVSNsnH7KaQKUiD/zheNDW4
	 NOPuSrfL/tfHdDQs+xa3JCqHs+YUXSq/SaXE1Uy26vs93607s/DUZUwMl+6dFHMyRiQT7
	 PhFN077koRU2Jq4U00TquY1GvT6o3Zrc1fGzesTjFWHStZsiRPE71KNUtbVt2/W3/Tppg
	 5q6iDkiKUIqqRz5EzLxW0lbTSAGMssYyK1OlH4ic9reJItvSzIpouA3KAoHHayDnq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q+Gmd1sP;
	arc=none smtp.remote-ip=91.218.175.174
Received: from out-174.mta0.migadu.com (out-174.mta0.migadu.com [91.218.175.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E11606A684
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 08:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E11606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q+Gmd1sP
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PlD2h1f8nO0ySwSnd6p/+VXojyvverpM47DMli3yjno=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620122; v=1; x=1799224922;
 b=q+Gmd1sPap1VCLZOdf6GMJtI647I7s4tdsrH8zed4q8EZGAmUC9N3Sr52tII61ilhzIRooYR
 OCzH3MW8vyRZuubqIXEm6q/zfv/WqhNKVOq1b3tIX1lVbKsejmw82p0pzf0PTynwF4Hl/fmXoz3
 9/lIrQ71/wJqeiAXs8LEYGGQ=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 04c1e87c48f1e9ec;
	Wed, 30 Dec 2026 08:42:02 +0000
X-Mizu-Trace-ID: 04c1e87c48f1e9ec
X-Migadu-Flow: FLOW_OUT
Message-ID: <243ac7aa-997a-4384-9146-edc37acb8aaa@linux.dev>
Date: Wed, 30 Dec 2026 16:41:56 +0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] LoongArch: KVM: Free page table immediately in
 kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
 <20261229081811.3406003-6-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261229081811.3406003-6-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Bibo,

Thanks for picking up the suggestion.

在 2026/12/29 16:18, Bibo Mao 写道:
> When kvm_arch_flush_shadow_all() is called, and the secondary MMU
> page tables are no longer in use. Since the secondary MMU page table
> walker is lockless, the page directory tables can be freed immediately
> instead of being added to a list and freed later.

I noticed Sashiko's comment about the additional smp_wmb().
Since the barrier is only issued once per page table page
being freed, I don't see this as a blocker.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
