Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431659;
	b=TCnp/CX6DlWJ/Nknfh18Fi5d0/zAR6IPHe9nhiLPqd5WkTcV9nFDGL2gopt2dLD155Ei
	 zK6kh5ShbfVpcvbulrnepoxh+G+CY1HsA7+Eq9CQlxMKPh8XkW+or+y0Bas5JBob9Sm0B
	 v/MEUriMSrHTGmwR1laDjzc6G79u3c/jxF1HVHiSDsd/I9X1NutYW1P17kJcu8vkAPpJ5
	 wKqsp/HEykk9rAdKmtDonXnu35Tl7JJsAzGARCHc6H3ReH0IIwvBZK6psTGmH5p+B941Q
	 H0L+0I2ORgIlQMexjXNzY+KcFpk620f9NYVnAsKindwhtmitC8mm68fn1LRoHlPMR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+fim3cxMITFvocFiPuAeT7Cu+eOkpIkKjZEP3epFxYw=;
	b=X0eityQ83EfxzmZvF+ZoE/bSjVbvLVxLWGGRHSmj+QvIbRBX4cZ5c6U6kK1XIU5NZ0V5
	 gcYiTwy+53/4u1EFq52C8ocn3WCf5r2rv+0Z6vbHV/AtbnIMX/SJzxJiNuxGv4nsJDVoi
	 Ly09eGYLGopMBiZ2m9eCSqLglHObtO0j6tRx586UC6eOE+Gu2goah/12B1b+Zrq33qutH
	 OvctcXUbmdKxqHlDJ99wooAsGzyhAg6c5MOtNn3EX2cMDdR96+tlJW30j1Tecnzr0u/FR
	 oiBGxLfFFQOep5WVlRZG0TrSeKDNARDb+ICeU6MIgSVi2RCBvb5/rwToiq8SfNF6Stg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDGh6yTY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE98C606A322
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDGh6yTY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BA761F0092B;
	Sat,  5 Dec 2026 00:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431658;
	bh=+fim3cxMITFvocFiPuAeT7Cu+eOkpIkKjZEP3epFxYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NDGh6yTY14rAhiQOlvtkpf12fRiMpk8ujM1lY1ZyyaGjU1Fa8tEEJhqOdYVrOYr+8
	 45NRcgJ91TSfq0MkHROBysE7yQPYhZz/p90RhBNZIeh2tiqxSkM1674kmvJztvDizY
	 Z2S/TmyCA8JdqK0CNrN+Q+SOLxYcsynZvA4y+u+YdvrAO/MH30PuWM7/siJ0f9fWT+
	 TeD8BRjXwv2N4fJ5m6eAH85BG8cAgh1YxJhRao9gCEn4BR74BkXHCDwlD6kfWf4lVV
	 ql7/oQ8+ST2SB9ErlSMrKlfET4nR0kX+HldLJHD1u2Qofs7NfeS+5hiMnffZYfWZ/W
	 Ao89eW4PPDTFw==
Message-ID: <sashiko-outbox-250849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 4/9] KVM: selftests: TDX: Add TDX IO reads test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lisa Wang" <wyihan@google.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261205-tdx-selftests-ii-v1-4-dd9f6b6fe20c@google.com>
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
 <20261205-tdx-selftests-ii-v1-4-dd9f6b6fe20c@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 00:47:37 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] kvm: selftests: verify_td_io_read() checks TDVMCALL_IO_READ not
  KVM_EXIT_IO_IN
- [Low] kvm: selftests: verify_td_io_read() discards guest assertion
  details on abort
--

commit 2b167d8c50bb8e1dd04c5f860d25f676be69f9b2
Author: Sagi Shahar <sagis@google.com>

KVM: selftests: TDX: Add TDX IO reads test

This commit adds a tdx_io_read() helper and a verify_td_io_read() test
case that checks both a valid and an invalid guest IO read TDVMCALL.

> diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testin=
g/selftests/kvm/x86/tdx_vm_test.c
> index 07bfaad422fe6..02b317371f61e 100644
> --- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
> +++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
> @@ -66,6 +66,33 @@ TDX_TEST(verify_td_io_write, guest_io_write)
>  	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
>  }
> =20
> +static void guest_io_read(void)
> +{
> +	u64 data =3D 0, ret;
> +
> +	ret =3D tdx_io_read(TEST_IO_PORT, sizeof(TEST_IO_DATA_VALUE), &data);
> +	GUEST_ASSERT(!ret);
> +	GUEST_ASSERT_EQ(data, TEST_IO_DATA_VALUE);
> +	ret =3D tdx_io_read(TEST_IO_PORT, 8, &data);
> +	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
> +	GUEST_DONE();
> +}
> +
> +TDX_TEST(verify_td_io_read, guest_io_read)
> +{
> +	struct ucall uc;
> +
> +	vcpu_run(vcpu);
> +	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_IO);
> +	TEST_ASSERT_EQ(vcpu->run->io.port, TEST_IO_PORT);
> +	TEST_ASSERT_EQ(vcpu->run->io.size, sizeof(TEST_IO_DATA_VALUE));
> +	TEST_ASSERT_EQ(vcpu->run->io.direction, TDVMCALL_IO_READ);

[Severity: Low]
Should this compare vcpu->run->io.direction against KVM_EXIT_IO_IN
instead of TDVMCALL_IO_READ?  KVM populates io.direction using the KVM
UAPI constants KVM_EXIT_IO_IN and KVM_EXIT_IO_OUT, whereas
TDVMCALL_IO_READ is the guest-side TDX hypercall encoding; the check
only passes because both happen to be 0.

> +	*(u32 *)((void *)vcpu->run + vcpu->run->io.data_offset) =3D TEST_IO_DAT=
A_VALUE;
> +
> +	vcpu_run(vcpu);
> +	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);

[Severity: Low]
When one of the guest assertions in guest_io_read() fails, should
verify_td_io_read() handle UCALL_ABORT with REPORT_GUEST_ASSERT(uc)?
As written, uc is populated by get_ucall() but never read, so a guest
assertion failure only reports a raw enum mismatch instead of the
failing expression and values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tdx-selfte=
sts-ii-v1-0-dd9f6b6fe20c@google.com?part=3D4
