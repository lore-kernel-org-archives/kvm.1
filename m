Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431921;
	b=3CRIDCh+YQsgSVRtMdzlpLTOgNbiFsclaQALsomIwyJAh3dVVu/iR6Qqyuqcr5/DRLjN
	 BDA/B5W71vzuFk76zgvAZp3z+i6cGydPKgBIQlpcDpkos9KuyMPdkyYaueuuM35oHILeM
	 sLkJ0Ibzb1gHXCKnrI7FT8bv82o4UFc1msDwGcZx0VYQ96vXdeGMLJ2x/8vWVCsh/pbUm
	 9HL7vy6ChkfDqZn9MrVDBB6nKwYRkldJ7Nn9qlabB2sbFqUqhygsgv/3gk7XEJOf9B0B6
	 6flNINygw9kHpKEHP98dRuGQSK55kBoczrZLei4NNfLYA/rjMD7yzzVYU6RTlCxHqSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lXxuLB3ZrSmwhkps7la4ChXjWspb4x7kpcjhMBhaLEI=;
	b=BTNPhDXkJ5qM3DjyRG/xdzTQigkHaniqG8FeSzgucJMOVC6RO7kracSQ9NKBPReKGyGE
	 Atl4ge16iA3gxwY3S4eoP3VCJyCJfQm5Gnjv0NQbvTPVleKaRHJjXgHNZxu1qr4Z18y4W
	 c2M4fidbtjj6MHdSbmd6ejwn2t+xdNpSaM8wY089FeoGJRJ2iobzFVymQhFY412ke4HzU
	 D+foLOX4FhIgnwOjbxPRPPsqGfAaI6+NwxocacV/Ear2pfhP3V/j0tBJJPDN36Sr1vENv
	 mDbTKNypJWcO17SYKSeejA45VmNJtG2BtMx89GyO5inPuJJR7+uaD0YKNnu2wALtBjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/L2rAWM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32EA606A322
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/L2rAWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42CE71F0092B;
	Sat,  5 Dec 2026 00:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431921;
	bh=lXxuLB3ZrSmwhkps7la4ChXjWspb4x7kpcjhMBhaLEI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j/L2rAWM4vexl8jwrB1ceM+68xpDA4SPa6R9Hwe6ZuL6lK9ZxxyN+ZKhkrjmauWKH
	 jCd0VDfuLX25ApcAc9x2pgz472HTMFERPXOYAVOXKekrvECGlhJujr0jDPfNio6410
	 BvMhXT1lJPVjT5yLgQyr38ylNAOVNySUPRD91kd4BLfRMqPe10XoCEcBZ9XfDbxHag
	 9nfi+OXoZV4ptWAiJVT7e7REoqnN+g/AhzPxCotWEXyth6LqW9HRikK+AWKB03X9bI
	 9dT/P9EundLCg5L4KC/ZK1xqiu0rS90drVdNWUysH2AM2xTNAAnHutOX+Uu6tQS5FW
	 on43LM4EDZzZw==
Message-ID: <sashiko-outbox-250856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 5/9] KVM: selftests: TDX: Add TDX MSR writes test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lisa Wang" <wyihan@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261205-tdx-selftests-ii-v1-5-dd9f6b6fe20c@google.com>
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
 <20261205-tdx-selftests-ii-v1-5-dd9f6b6fe20c@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 00:52:00 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: TDX: open-coded ioctl(vm->fd) instead of
  vm_ioctl()
--

commit babee75eda577fd6f7515ca6cc87a220d59dce44
Author: Sagi Shahar <sagis@google.com>

KVM: selftests: TDX: Add TDX MSR writes test

This commit adds a TDX selftest and TDVMCALL_WRMSR helper to verify
allowed and denied MSR writes configured via KVM_X86_SET_MSR_FILTER.

> diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testin=
g/selftests/kvm/x86/tdx_vm_test.c
> index 02b317371f61e..5e043f1fd62c4 100644
> --- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
> +++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
> @@ -93,6 +93,65 @@ TDX_TEST(verify_td_io_read, guest_io_read)

[ ... ]

> +static void apply_tdx_msr_test_filter(struct kvm_vm *vm)
> +{
> +	int ret;
> +
> +	ret =3D kvm_check_cap(KVM_CAP_X86_MSR_FILTER);
> +	TEST_ASSERT(ret, "KVM_CAP_X86_MSR_FILTER is unavailable");
> +	ret =3D ioctl(vm->fd, KVM_X86_SET_MSR_FILTER, &tdx_msr_test_filter);
> +	TEST_ASSERT(ret =3D=3D 0, "KVM_X86_SET_MSR_FILTER failed");
> +}

[Severity: Low]
Could this use vm_ioctl(vm, KVM_X86_SET_MSR_FILTER, &tdx_msr_test_filter)
instead of calling ioctl() on vm->fd directly?

vm_ioctl() provides compile-time ioctl argument size checking, dead-VM
detection on EIO, and formatted errno output on failure, matching other
x86 KVM selftests such as userspace_msr_exit_test.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tdx-selfte=
sts-ii-v1-0-dd9f6b6fe20c@google.com?part=3D5
