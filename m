Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620073;
	b=US1o5WX/2e/xtnxETG+W8MYjUw9tnGM8xhNKEuLLt5SDbGNLGtglytnv3ythTRp5jIFA
	 9eWwSYmzpQ3i2x61TDEBqUvqQwyYGvih53yxeffc7y+D6v3zJ7jDphN3hzC7WQVYXvWx0
	 t8DfCrPHaCT2ErCqBxJBJGnO9CVOwyPzgYsmong88J61TrBR+pKmz8AQ/+6uPcAPBnG7F
	 9DJ0gjjchcw3s98xg0cTb4vQ/7WbKNiQOMP052Ej6yCBXNsB7MaKNG/d7O8e5D6YLwCit
	 5cL6Y5P+tWHGns/rq4vboJjdvzJwN7sZNdBFwflN0JAXpS7bC0Zux82inGMGHcY2JYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620073;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sO2WJeh0FXVTLAdrJ0A117MOypB9Qc2UxLBOhjSmIHs=;
	b=RLrWUoiEfhBOU+Wx9QYCA/QrE9ClGINFA5POvxwWmywY/lzQyhKGH4M0A7XblatD6Qh/
	 PwTUnDK4SwRQ+qzzpsZ21OZDSTp8IYRy2/R4ucOG/5DYDEymGhRlpfR17BKYDoiT6nnEx
	 CFTIB/D6Sf+XyI+1B48MeAfT0VeFp6M6YkULomsev5QvwfmBeD1pf2l/NzPacjIqO/c6j
	 c1cDjWUADsL0aI5XfwoDsxJkpKiEk162EQqBu8OT4uJ6/W6NIc7Uqrsv0XrLO2CG7ktuT
	 9n7cG6e0MuGUrqVB6rDtBi+ldYdrAb2NHsPS+oSiA7Z6rNoCKoC/rqeACYryCB5cFxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tWmdRfGz;
	arc=none smtp.remote-ip=91.218.175.156
Received: from out-156.mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0DF606A683
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 08:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0DF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tWmdRfGz
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zYGIn2uNN6lkXAVNQIwpfUJIMY5bGG0YRNMyp4XVZTk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620069; v=1; x=1799224869;
 b=tWmdRfGz0AnNyRMA2ZGaKvnbZg9f3PUoPyt9i7K+pwINX7Fe9onDoXXRVxKT1ac8qpTCFt4j
 z6tMxITvif1WEiMD4ISG1D0CVGPvpgn2P0v3Lx8vj+9WTA39je+41gn2/0FLqlcJvMt6jXaVwvU
 SsC236zCAFV4LmKdQuG1si6k=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ab1ab36b1d2ba12b;
	Wed, 30 Dec 2026 08:41:09 +0000
X-Mizu-Trace-ID: ab1ab36b1d2ba12b
X-Migadu-Flow: FLOW_OUT
Message-ID: <dc674856-d916-404b-8584-55f13e850fb0@linux.dev>
Date: Wed, 30 Dec 2026 16:41:00 +0800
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
Subject: Re: [PATCH v3 4/5] LoongArch: KVM: Move page table walker out of lock
 in kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261229081811.3406003-1-maobibo@loongson.cn>
 <20261229081811.3406003-5-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261229081811.3406003-5-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/29 16:18, Bibo Mao 写道:
> kvm_arch_flush_shadow_all() is only called from
> kvm_mmu_notifier_release(). At that point mm_users is zero and no vCPU
> can be running, so after kvm->arch.pgd is published as NULL under
> mmu_lock no new walker can obtain the old page table root.
> 
> Move the kvm_ptw_top() teardown walk out of mmu_lock to shorten the
> critical section and avoid holding the lock while freeing the whole
> page table tree.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

