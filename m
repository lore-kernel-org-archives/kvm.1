Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091031;
	b=oYNptPCCw2wI3BUVeCc4Lwp46841uQenFt7yna248s7ZgKL+tkENXnKrMCZ9N8pNOxs0
	 b5oa13Nl9rMiVkXsk4yDy99j5zgXGF4FoBZAV8n/OcfC8zB+irzJhS9LcsOBqQaZ5j0p+
	 H0EerjPo7VkMtgovdmk7oQCfW5XBqd1oOSqRRnnhpfgQtuIJzKx3xiLHpLVEaHmKvav2b
	 vXcpyMR5FeO7aeDeTJ+uDXRADSlAPqunTMGo8TG1vjyXFFU8ofr9mzsmzL95JP/ur/tIU
	 n2oDI3uVJxWrOXv4VKmu2sMIuVRQi/mZcTcmMYck1/UZ+kCCl3BbTsCsPCYHmmTRrhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091031;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WAeCCs+P7GIFmpaGcXJhcYumJVdybpqicljqXhvUStg=;
	b=2WHpECVen+PmUooa+SrNCoTGfWk6WOSNO/BVPTkPd/g9NXMimMFlknHjwJWQsuyPYSCq
	 THJe8u8eUDUCzxfotOrKuMTYuDraGlJigfkXY1T/M58ON1/MG13LbK160S8ZoQTUKPo16
	 4ttFzmpggC5OwuHFRzckPfvOIimjthwbg/yH/RL/JR1w1O5S8jCoT5zrP/KJ6hlxzgRVs
	 dhsYoEqB0dmnm1OhwMHfH3s5xHchkKszwDOCCcPM9nxAV8WdBR/4gm+Yyf61mXC4ithcF
	 GvpHfgdkOhYQtcQML8FF80/ddF0W853/MFFl+RlOEtHBGwCebckKqmOsEh9wqig2h+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZsYLRfeV;
	arc=none smtp.remote-ip=95.215.58.39
Received: from out-39.mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40445606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 05:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40445606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZsYLRfeV
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HVlMsHU8mcRLXyUxUOQrkU+E6sNaaOhjL1xbBS29qyQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798091028; v=1; x=1798695828;
 b=ZsYLRfeV503JcCi86SvGDdzUvQH0+KIbsxFqLApbeBsulq81jE9Rh5BXnLwzUOA/I+IkkSZq
 972SqYGrenKVv+liENud7tsHYlc6VJIAv0L2aHOl2ldQX7wWTQy5SlOLy6O5N0Ogi73dnSKMRQ3
 KvalJ1jv50VZZE/lID+CX+Es=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 40f444006aa91acf;
	Thu, 24 Dec 2026 05:43:48 +0000
X-Mizu-Trace-ID: 40f444006aa91acf
X-Migadu-Flow: FLOW_OUT
Message-ID: <0d0cbfb1-53cc-45e2-abe7-fb705b20006a@linux.dev>
Date: Thu, 24 Dec 2026 13:43:44 +0800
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
Subject: Re: [PATCH v2 3/4] LoongArch: KVM: Do not flush remote TLB in
 kvm_arch_flush_shadow_all()
To: Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261224011801.2691478-1-maobibo@loongson.cn>
 <20261224011801.2691478-4-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261224011801.2691478-4-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/24 09:18, Bibo Mao 写道:
> kvm_arch_flush_shadow_all() is invoked from the MMU notifier release
> callback kvm_mmu_notifier_release(), which runs while the mm or VM is
> being torn down.
> 
> At mmu_notifier_release() time mm_users is already zero, and KVM only
> allows running a vCPU from the VM's owning mm (current->mm == kvm->mm).
> Hence no vCPU can be running now or ever again, so there is no need to
> flush remote TLBs for the shadow page tables being torn down.
> 
> Drop the kvm_flush_remote_tlbs() call from kvm_arch_flush_shadow_all().
Reviewed-by: Tao Cui <cuitao@kylinos.cn>

