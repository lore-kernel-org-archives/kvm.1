Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654204;
	b=x8u+4VpCmhR37r63ZePkgOeUaupYpKEAAI6HQclKThspS/6+evug+dwQJ1tPdtABPmv6
	 LPCB9oSu5UidnRaHttXW8fh9dbCsqBD9yWzWw3NzUgmvCB4L2IvSPVPaKc8NJY/hJSBjg
	 w8sI3xmSMgOIAcNCf5Ef1ZrYdxygY/0H2A/cv8qWcceFKIKTrTQKglmt9aVi5nzuJpEdF
	 rOO7dpgqtbZH4OQATB9Dojx0QnatvwK304r4TBUK/1mHO8yNE+MEzj7fD7sSv1J9gckp6
	 5niqD7m0g3JD++FFbU379yTo7XaoZxSrj5vz8wB2BsxuAyGWy/OpdVkWGyu3hJIAvTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=c4gZzSfECvq6Url2YN9MMB53izU9V8cHR+HrnckH/y4=;
	b=vYIy3VbO6kPamV6RWdyZ76uz3FgLaxeftdt+ZUpoalU5tnwBnVJ2Vw68l6jUqxSg10Wp
	 fyvPBNooo+6fzIOeiZa2T9hQVkgZ0IBdcUa8To9yegs5BNrLrWXZ6yH2FSyVe0Ul5t/MI
	 hggwPquFj9pz7adgnWmSCqCwdakuPFJCtFpuuN6Ir5w5XRDFXQVhvGXkQwL6aFOuMj1K1
	 A99G+tAynFVDUXYFx0LxR9qsUdOne1eZ4wTrB0itKHp5P8hXplFkj/xQ2lqKGLDR1+L8c
	 sFaWg+eeyBJlbtn0Fw34CFhC7UPEoXxlZAxCn24SRhN/wMJNsDz9A0oKlbd+Tnz7+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTAU0gUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A312E606A332
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTAU0gUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F6E1F00A18;
	Mon,  7 Dec 2026 14:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654204;
	bh=c4gZzSfECvq6Url2YN9MMB53izU9V8cHR+HrnckH/y4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KTAU0gUNf6ox6qggybgs2p63epHSwtGRpexlUuvuDpdtGLWymdsE2bwc5308/jeJQ
	 kUEL2NxPtEQ3ffpfDs0JYJyoZza+FAImLiLd342oUoYqpPtyPLtXQaQ9uKAOskwFgx
	 DbHzRVK2p44tKF7rDD9/WZgpjcCVTbf47lpBJ1ZguKkWK339LySZBPus31ZnsjVZOI
	 lBsXot2DId6bzdgEfJfmhWFkK8fGsw3OcgpK67KqGcORNfTrd0QEHQGejLSrO5uyqq
	 7+fc8s9JGZrJSDoVIjGXUWVwPbspQpIXge7fKjgvizNTsT0v2EtOYNSpXU1CiQg7PI
	 aA9TdLELg5n7g==
Message-ID: <sashiko-outbox-254257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] riscv: vector: Add a guest owner
 invalidation hook
Reply-To: sashiko-reviews@lists.linux.dev
To: "slack up" <yxcnew@outlook.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <OSNPR01MB7388486553C04029BDD453E8C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
References: <OSNPR01MB7388F697464229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
 <OSNPR01MB7388486553C04029BDD453E8C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:36:43 +0000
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
- [Critical] riscv: vector: softirq nesting corruption in
  riscv_v_start_kernel_context()
- [Medium] riscv: vector: duplicate riscv_v_enable() CSR write in
  kernel_vector_begin()
--

commit 436473c7d51b9afad89a21dd1876240ba6e7321e
Author: Xiaochun Yu <yxcnew@outlook.com>

riscv: vector: Add a guest owner invalidation hook

This commit adds an RCU-protected invalidation callback guarded by a static
key so KVM can be notified before generic Vector paths touch the Vector
register file.  It also moves riscv_v_start(RISCV_PREEMPT_V) and adds
riscv_v_enable() before put_cpu_vector_context() in
riscv_v_start_kernel_context().

> diff --git a/arch/riscv/kernel/kernel_mode_vector.c b/arch/riscv/kernel/k=
ernel_mode_vector.c
> index b9481a3e40e3b..ab23c333b19e7 100644
> --- a/arch/riscv/kernel/kernel_mode_vector.c
> +++ b/arch/riscv/kernel/kernel_mode_vector.c

[ ... ]

> @@ -181,8 +219,15 @@ static int riscv_v_start_kernel_context(void)
>  	/* Transfer the ownership of V from user to kernel, then save */
>  	get_cpu_vector_context();
>  	__riscv_flush_vector_context();
> -	put_cpu_vector_context();
> +	/*
> +	 * put_cpu_vector_context() can schedule. Start the preemptible Vector
> +	 * context and turn VS on before releasing the CPU context so a switch
> +	 * marks the state as IN_SCHEDULE instead of requesting a restore from
> +	 * uninitialized kernel Vector memory.
> +	 */
>  	riscv_v_start(RISCV_PREEMPT_V);
> +	riscv_v_enable();

[Severity: Medium]
Is this riscv_v_enable() redundant with the one in kernel_vector_begin()?

kernel_vector_begin() already calls riscv_v_enable() unconditionally right
after riscv_v_start_kernel_context() returns, so this adds a second
serializing CSR write on every non-nested preemptible kernel_vector_begin()
call, even when KVM is not in use.

Since commit abf33d62127f ("riscv: do not read csr in vector context
switch"), __switch_to_vector() checks RISCV_V_CTX_DEPTH_MASK rather than
sstatus.VS to set RISCV_PREEMPT_V_IN_SCHEDULE, so enabling VS before
put_cpu_vector_context() is no longer needed.  Leaving VS enabled here also
causes a hardirq during put_cpu_vector_context() to set
RISCV_PREEMPT_V_DIRTY and trigger a save and restore of uninitialized kernel
Vector registers if preempted.

> +	put_cpu_vector_context();
>  	return 0;
>  }

[Severity: Critical]
Can calling put_cpu_vector_context() after riscv_v_start(RISCV_PREEMPT_V)
corrupt kernel Vector state and preempt_count if a softirq runs inside
local_bh_enable()?

On !CONFIG_PREEMPT_RT, put_cpu_vector_context() clears RISCV_KERNEL_MODE_V
(so may_use_simd() returns true) before calling local_bh_enable().  If a
hardware IRQ raised a softirq while bottom halves were disabled,
__local_bh_enable_ip() runs do_softirq() synchronously on the current stack
without passing through entry.S, leaving riscv_v_ctx_get_depth() at 0:

riscv_v_start_kernel_context()
  get_cpu_vector_context()       /* local_bh_disable() */
  __riscv_flush_vector_context() /* hardirq raises a softirq */
  riscv_v_start(RISCV_PREEMPT_V) /* depth =3D=3D 0 */
  put_cpu_vector_context()
    riscv_v_stop(RISCV_KERNEL_MODE_V)
    local_bh_enable()
      <softirq>                  /* direct call, depth stays 0 */
        kernel_vector_begin()
          riscv_v_start_kernel_context()
            WARN_ON(depth =3D=3D 0)  <-- warns
            get_cpu_vector_context()
            riscv_preempt_v_set_restore()
        kernel_vector_end()
          riscv_v_stop_kernel_context()
            riscv_v_stop(RISCV_PREEMPT_V)  <-- clears outer PREEMPT_V

Because depth is 0 and RISCV_PREEMPT_V is set, the softirq's
kernel_vector_end() clears the outer caller's RISCV_PREEMPT_V and returns 0
from riscv_v_stop_kernel_context(), skipping put_cpu_vector_context().  That
leaks the softirq's local_bh_disable(), causing handle_softirqs() to log a
preempt_count mismatch and reset preempt_count; when the outer caller later
calls kernel_vector_end(), it sees !riscv_preempt_v_started(current) and
underflows preempt_count in put_cpu_vector_context().

Meanwhile, RISCV_PREEMPT_V_NEED_RESTORE remains latched in
current->thread.riscv_v_flags.  On a later trap exit in
riscv_v_context_nesting_end(), it restores stale or zeroed kernel_vstate
(including vl and vtype) over live kernel Vector registers, which in
__asm_vector_usercopy_sum_enabled() can write past the destination buffer in
copy_from_user() or leak stale kernel_vstate bytes to userspace in
copy_to_user().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/OSNPR01MB7388F69746=
4229D40B6E1127C2572@OSNPR01MB7388.apcprd01.prod.exchangelabs.com?part=3D1
