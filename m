Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238692;
	b=YLlAhZ5p20+TL17IIP0oYfNM0kGRggA+gSlmSblptCyfUkTbYv8ga7AVnJmrPAtkmYbq
	 CYOKSVVjhCsEFbrK3hMUZy90ENQsUhOPUhxYCx3n72KHypB3MKRdlK3qirgWKcmDpN6ik
	 DoAnj1elVMxtatdWBS/ZMuFidL/n9Y1hXeGtLeb09myztxlIaFoopU/e9oj7rgfqSg1VY
	 LETgQEUcIYsRatJBADkIrC8Hokb3FB/cjnfO5WB4PGv7+Vd7ndMAxHpjwED9wmiV23Kdn
	 cNKiuhLBpq4riGc6IoeCisFG49mT8DZl3Hv1YL1dAsrajQMe14dYeAdgH6y+r3z6tkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238692;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AnRM+fTM7eIdWnDQ6OpEWZQCJTeWYCHYV9bE4OesmoI=;
	b=tR7CCZMpsQlPMwsf6WWekD/2znBED1zYc7hFNi//03c8ZYuP2xI0BKTCTCEl03UPaDln
	 Oi5J9Ngm4QXVDhTern1sKTvARXbKZ6GeAAhjGLIIj0Hx9D3alZIp5gQTtBcZY7Pgz1iDm
	 vcK3YLcLfuZqE/TNpuEoZmgkd1o/EQchJ3+q3iREDt1DTHm1Bsy7Lnmr+dRNshi8Ra9QC
	 7P2Rkb0f0j5cPY0FB/1H09B1RnHW1zQEc5R4KS9Vmgp2E7AVjNR2iWI4MKviZwXVLFOZ4
	 NS7dC4JlzyTnBK4lzRJbBplX8+XQS0eLb+y0UFt/R/EnCe9qSU8c0OhEZOhKE8XKs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q90dumUf;
	arc=none smtp.remote-ip=95.215.58.79
Received: from mta1.migadu.com (out-79.mta1.migadu.com [95.215.58.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E21B606A329
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 08:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E21B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q90dumUf
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=b319W1syEu7s6DUlYq5iYIJ8GRnDCI6mEIBj/0qr+t8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797238689; v=1; x=1797843489;
 b=q90dumUfmjvWOMuH71X/QABAdUh7TJtTzY5gEevg+1zsZVXBuGjnHVmGRm93Fq89FNVX9BSd
 16YGYcQCpK9KgoVam075Qie6Bh7zRG+U58C/8N9cOWZrcBr6yHqEOmwXfBAeIwVIhD6HtrfsoHh
 qOma3W6NMSwZF6nI+tEuoyYo=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a27c936173ca0750;
	Mon, 14 Dec 2026 08:58:09 +0000
X-Mizu-Trace-ID: a27c936173ca0750
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	Oliver Upton <oliver.upton@linux.dev>,
	James Morse <james.morse@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU operations
Date: Mon, 14 Dec 2026 08:58:07 +0000
Message-ID: <20261214085807.3421539-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210110722.31693-12-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-12-steven.price@arm.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Steven, Suzuki,

On Thu, 10 Dec 2026 11:07:21 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
[...]
> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
> +			ret = -EINVAL;
> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;

Could you check kvm_vm_is_protected(kvm) here instead? Protected guests
in pKVM don't take stage-2 access-flag faults either, and
pkvm_pgtable_stage2_mkyoung() only warns while kvm_handle_guest_abort()
still returns 1.

Cheers,
/fuad
