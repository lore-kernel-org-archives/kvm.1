Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056474;
	b=lmZuYFFf8FIeJdWv3u177SvtyWBwYwAA8sQqku7n4hMWi5cmxmlT5lvNzEG9nizHlMI2
	 1Q1DvxRvzStN8tky9RMG3vfBULnsNjJYVq9GgVGm9VF3xp5+QeVJtRF1nX3v8nVuOVvxR
	 6kpd6buWb5s9Akiz/5GEHTQMfw4rh2CeIqtrTJ8gquZI4tZ5GbEaS3JG4yIRaaxPHEEMP
	 CxoscplhGwBlzzhPHDBg52t4HVNWWO7c9urLHh1J4ksDuvRKPK9dBhB2ly2EjEgH87zMC
	 FilAo1+4vzzB1ou+c+ZHRecCnfjYVkwpQ6H2JTJTbNno4xmSr2OEIratsfZuFlv6CIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056474;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=66Z8ikq4HBdZqB9PB9F0nwLXTM3C+biOUVV9EXl2yZU=;
	b=Do9F60Q0gglqbjSZkjEQCrElYx5d2oVMpGyb1PaPkeOBzri3xu+ZneHU80PUbMXpz9CC
	 CfLXdten8j2ZMNTWsrQtEG/UXO+znL8PwEy+qn9oahJeO4YRxfwWtt6Dmnee7jXYZUvQL
	 I2vGfJ+IPqmdjOmUgGqKWKKaJwtY+xkhfwZZvOm4rHTXSSL1j7HMII/TACCmTBLqfPDnp
	 HdWac7o1f+gR38RY1ZOWHJxYI6BrmPuFnWzbHUZ6LMtzIR8XfybYlpFCKnTbxfwzBvfs6
	 xXD4kVYPeO8VnvJ5fgzzSZdVGG0DADbL9KNkBfC1LIt8DLXPiZBqqXrjE7IqkyZs8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfrC25n0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC15606A31A;
	Wed, 23 Dec 2026 20:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfrC25n0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3101F000D9;
	Wed, 23 Dec 2026 20:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056474;
	bh=66Z8ikq4HBdZqB9PB9F0nwLXTM3C+biOUVV9EXl2yZU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QfrC25n0WCsUDpzGyvJ+aYycrQ1iX15zIbZZHXzBge17BmYvgL+oe9oTiuFzs70QT
	 Q+jVhcYRKE9QiQNUlvzL51Tu3heMjimIoearlMDwq2yiG/m0iDmewcj7u4e4nzDgNK
	 qZPgiyZkqCrzz9tDY7+w7WMoS+VPDZzaF3YMs12TC0j4OUITXzLqwdsIwmK2xJJ8nh
	 Pknbvf5e46pw+RPU3d7SYGJLHZ3MvT0pS+LFr+i3G8BaC243CmphbZdhKwa5vApb4n
	 vCg79vC7vmF0QPDFtK5iHDqmMNEL76Fr1Y32VpMgi4NBZpVXAhZHpPxcBf9hz4FLTH
	 zJ/jh0J0DM2+g==
Date: Wed, 23 Dec 2026 12:07:52 -0800
From: Oliver Upton <oupton@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] KVM: selftests: Finalize vCPUs in the pre-fault dirty
 ring testcase
Message-ID: <aywqGH4rttEAyj3v@kernel.org>
References: <20261218004144.10618-1-seanjc@google.com>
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
In-Reply-To: <20261218004144.10618-1-seanjc@google.com>

On Thu, Dec 17, 2026 at 04:41:44PM -0800, Sean Christopherson wrote:
> Finalize vCPUs in the pre-fault memory test's dirty ring testcase to fix
> a collision with an in-flight bug fix on arm64[*] (and for good hygiene).
> Once KVM arm64 requires vCPUs to be initialized when pre-faulting, trying
> to pre-fault will fail with -EBUSY if the test doesn't init the VM's vGIC.
> 
>   ==== Test Assertion Failure ====
>     pre_fault_memory_test.c:334: !ret
>     pid=23429 tid=23429 errno=16 - Device or resource busy
>        1	0x400977: test_pre_fault_dirty_ring at pre_fault_memory_test.c:334 (discriminator 20)
>        2	 (inlined by) main at pre_fault_memory_test.c:424
>        3	0x416987: __libc_start_call_main at libc-start.o:0
>        4	0x416dfb: __libc_start_main at ??:0
>        5	0x400faf: _start at ??:0
>     KVM_PRE_FAULT_MEMORY failed, rc: -1 errno: 16 (Device or resource busy)
> 
> Link: https://lore.kernel.org/all/20261207142851.3709151-3-justin.he@arm.com [*]
> Fixes: 0a4c6ef2d632 ("KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring")
> Reported-by: Mark Brown <broonie@kernel.org>
> Closes: https://lore.kernel.org/all/05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk
> Cc: Oliver Upton <oupton@kernel.org>
> Signed-off-by: Sean Christopherson <seanjc@google.com>

FWIW

Reviewed-by: Oliver Upton <oupton@kernel.org>

Thanks,
Oliver

> ---
> 
> I'm going to chuck this on top of kvm-x86/next as soon as the lore link is
> viable so that linux-next stops failing, but I'll ask Paolo to grab it
> directly for the "official" commit.
> 
>  tools/testing/selftests/kvm/pre_fault_memory_test.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/tools/testing/selftests/kvm/pre_fault_memory_test.c b/tools/testing/selftests/kvm/pre_fault_memory_test.c
> index 9588781fc540..1f4a7eedc916 100644
> --- a/tools/testing/selftests/kvm/pre_fault_memory_test.c
> +++ b/tools/testing/selftests/kvm/pre_fault_memory_test.c
> @@ -312,6 +312,8 @@ static void test_pre_fault_dirty_ring(void)
>  	vm = vm_create(1);
>  	vm_enable_dirty_ring(vm, TEST_RING_SIZE);
>  	vcpu = vm_vcpu_add(vm, 0, NULL);
> +	kvm_arch_vm_finalize_vcpus(vm);
> +
>  	gfns = vcpu_map_dirty_ring(vcpu);
>  
>  	/* A ring entry is a host page. */
> 
> base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
> -- 
> 2.98.0.rc1.299.g237ac43ce3-goog
> 
