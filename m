Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930087;
	b=gkason8F4UjpgLeCfPHBRxJJ+wvaq8kvu4MTMebORa7XLrfkP7Jdb5/uXEDKHSZEEpmn
	 mNOwTib/a4m+qgzMTVbQv7lL3KdOH/r2pPtxHXypIpOIB/Jo2zNRy1d2zbXUo03NDX0pN
	 3+HqtdZNnvCx4wixpy8Jt7dtsYlmrjfLC1Z0j/b7DT6br+uDUGjOLRTieHZpzQj8S0mDm
	 iqok1HJThjCaZBTqjQyWh/SEhgN0Etirle4zWwnu6xUHSkga0zlRWaTaOwzJ8HkG0be5h
	 vqzsLI5SGA1jv36nNF/EMSRIPIzlSzQd3JGXqkuz0MSbjbITxSz/ZgpQWi5Rpqwqc9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
	b=tJwbXTiE0mzBl3aBJ9G7c8wZl+Lz3v/br8xUiydZMK91D59ZMgInj/UQ0h1SyC21/wTO
	 JZHNUzGZfyON6Ca8JAt3DMtHPhk0AjTRnDxsE+MJwujB2tsSHXKbiiyIp2mCaD7OvIuU1
	 R+oB6BoVWFFcERewCm6xQcBEPmYx9wGQmNzgnaWp002GyhXqMUhP/qx6hobmRoVOEjqKJ
	 h6bQovwQGFyW3Zg/XE4xSfY0D7ZfniFukNpZUq145JprgLEyyhIRPLG8E/2MspiLXoRfg
	 UuQyfk+qz6I8oWw5pNzu8zhffaIbVoxFa0z4G1Wr1lyHgbbOPUOBFmwtX11c3qN93Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=tPlTZuKU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E33A606A31C
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 05:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E33A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=tPlTZuKU
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so6171344f8f.3
        for <kvm@vger.kernel.org>; Sat, 28 Nov 2026 21:28:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930085; cv=none;
        d=google.com; s=arc-20260327;
        b=YZ5S8J0i6shgIqkzBRQGnywDXcmO8GFv3fkmyUah+PZxpSqQ4QFglgiCd3DfVe0HF8
         pbkKWtrQSdBDWdySUoefVoQUiO42V/F8GqKhHKoBW1jwMlnc0eRBdl7ZpaaurjadznGC
         aYovf9dRDObWT93Kk4L3O6mmB5Y6z6h18ysBkqvwGDDTBOo978Ryr+MuGDgz6fsQ8Yp8
         CehicQcXQK4PzgrmIo2olSLHiUl9y/0qRZ/yjJVbFHuu/6UfWjyp7pnnTFnFXqDwqpQe
         sgnn7PN9cGgowWl+lEjFb6XXYc3MgIzlwU4hNuwnfajNswpE52tjuzItUPaqCvtj7Z2O
         yfGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        fh=zZL8pLV4SR7wZms79/dYRM2ZaaORt5tCQPYRCF5ISJ4=;
        b=bKFl8XV8tsj90MvxNNXHlUO72ImKd2YEbHz6xYjjN2CV0wFF4bFqzAvkAkKLYOmUkJ
         fHX3L9texA8gPHlCuf4YcQQ90QU7JbYazUxS1DNNSGkbfLsUDJ9SaKpiuFGx45ofzkeK
         vUXonYRoa0vtPZM+cNUfetxKROm/m/YY9cACgUONWTtUbB6geM7ljenW6ttVN46iiTYL
         tl8Wnwk/MT99m0L9J+1MPFgfMZJeSNMppTzoetNFXyjWNxTExWhwPUBPIeic4T0QzZEb
         lwOIQsSme6YuAIw54fDm9WQUN76o7gFtCyo/nAVxMumDJXajjtyvb44ZS3TUn+fMKO+c
         es/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795930085; x=1796534885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=tPlTZuKUS29QaobwKT16PP5N+ilI8gRS6fMNqGkdQgKcg8omCiWm30ZtT2W0z+bIDD
         /Z8FLES9ETJqiqHNrbB1cvUPgu6vpaz5svYFI5wXDnSG0pPpHzCkdiOoLhonsc1Fg0rj
         eZEPwWtLCWhUglpHALH8ApFYYcZMrcAtZXH66REz2CWvx5+eC9Y8NnV5z/1eVLjnQJgS
         iI3rxkAQ35WQcB19jYC65c7H3JxibL/HB8ExHN+i+d+05HcN2TV3tXlXWFn3YT0mWbIu
         lefOj3t6ZfEU0l4acVT1lFWcrZJ0OWsNJEl6T2hY7nWlE5rPjZ5fioJ5zx5awwk2t5AJ
         tFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930085; x=1796534885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=Ow7cUuIA/jMixRBT3AHS8d+jAx+ABR4SZKLI4dmWoNDTVEm7dswYjjGnYcG5rPjyB4
         2o7LALoketeZYcDTVcGTzb57URVJM1Z/F+yeWlgX4wk5hCeoagSbsIfE2k4GvSxVXe9P
         4plF+RUBPCk2aS+zq0D20yBhcgxK0R2ilTV8GU7gMCnxA10O9bMv10gMdk1a3I6nbx+v
         WiGRjW4ZY4UYooPh4Wq2yxpZQnAiFMNVSzNvg94tHgLI2jdF28r1q6S8ASRVAQUehCgA
         GMAwsItybyM4RAuWviGrkoT5s3ir/mW3hFktkKEUZXgJTEjtCYq8QBe8sVevXcxghZBF
         DalA==
X-Forwarded-Encrypted: i=1; AL+hErGFeLnCpLdNC99iszWWLDjVtkhMNEnKUNldxf1x0nHYuMqMorIRkReH/ls9/eWfS7eeGgY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/F0tt1GgAWUmSirTWt3v4VH9xNrTw9rk4FHRQhuX8Yq4p5p9jI
	nsfo0dT47P5z9rp0SDxx60X87j3sN92/l52wJvz97v7UI1lL+R/ppG4c8bhz7jtG13R/8vNqR4b
	O+I3OEH+vyXzTnVgo03nPMalw43yipneuCjso4yJ+KA==
X-Gm-Gg: AZFdTZdq24tWsFghLsGUR78qDIN2rfLkUVLYrxbLihApBxP8ajDD3aFAsjXf++7P/p1
	hBg+h4I2ZYLHFvNCysD0GyUTERish6CNEwH3fAvZeUvmD+GhJN/JO5QKfwU3HU66UtHzOjkf0uw
	jRgC4RE5amX1WCQgGaRthvcuQ0DJBCxWVTXhExJier/t6koGmXRq2ZWg88JgsyKZxElAGRuQhu2
	cRvxGBbGVxIwI3I5jySTsodReszGj+NdSDV5XPaPtbqDF9SEeQnaDHwI1Rk3C5Ii4x6Us/KLXap
	EpnO4/drXzRapx73Qq+dYMyTvW99Ts/6CdOk+BzVDZIDA/4H7dBrHbiw4+m7Imn1dxY4ckZEKEl
	r2Moci/+CsdnlIpkTf22vDhYT5Ws6vuxIm+SlxG+MYFR0eut+sFGQYoLgSosOHZEQ92Dpt23Psp
	fQm+vQTrn0JbLQaVOpB70ktUdJxc1pC94lFcYyNmhXztO6cESBPdW0+gue
X-Received: by 2002:a05:6000:2906:b0:4a3:777a:a964 with SMTP id
 ffacd0b85a97d-4aba58de987mr58927214f8f.0.1795930085440; Sat, 28 Nov 2026
 21:28:05 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
In-Reply-To: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:57:53 +0530
X-Gm-Features: Aa3M54rW7Q9V6BD_mvxCU9PzCBB7X6o8Y197f4Rn4h1YUuvvQsbebK3q5w-UfD4
Message-ID: <CAAhSdy1XFMQDja52KKYA9VOfQ313PdMSYFBPaxjXwL_rXBT-fA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] RISC-V: KVM: Preserve resident guest Vector state
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Paul Walmsley <pjw@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Xiaochun Yu <yxcnew@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

On Tue, Oct 27, 2026 at 6:52=E2=80=AFPM slack up <yxcnew@outlook.com> wrote=
:
>
> From: Xiaochun Yu <yxcnew@outlook.com>
>
> kvm_arch_vcpu_put() saves the guest Vector state and restores the host
> register file. A later vCPU load on the same hart saves the host again an=
d
> requests a full guest restore, even when no host user touched the Vector
> data registers in between.
>
> This RFC keeps the guest Vector register file resident across a vCPU
> put/load pair when it is safe to do so. A matching load restores only the
> control CSRs; all uncertain cases retain the existing full-restore path.
>
> The series is intentionally conservative:
>
> - every dirty vCPU put still saves the guest state, so guest memory remai=
ns
>   authoritative for migration and userspace access;
> - a per-hart owner records an opaque vCPU identity, an allocation cookie =
and a
>   state generation, without retaining a dereferenceable vCPU pointer;
> - task Vector save/restore/discard, kernel-mode Vector use, preemptible k=
ernel
>   Vector task resume and CPU state changes invalidate a resident guest be=
fore
>   the registers can be reused;
> - reset, dirty saves and KVM_SET_ONE_REG advance the generation;
> - KVM_SET_ONE_REG advances the generation before copy_from_user(), becaus=
e a
>   partial copy can modify the destination and still return EFAULT;
> - the optimization is guarded by a read-only module parameter and default=
s to
>   disabled. The generic invalidation sites are guarded by a static key.
>
> Patch 1 establishes the generic invalidation boundary without changing KV=
M
> behavior. Patch 2 adds the owner tracking, CSR-only restore and tracepoin=
ts.
> Patch 3 adds focused lifetime, ONE_REG and partial-fault regression tests=
.
>
> This series currently depends on the separately posted build fix:
>
>   Message-ID: <OSQPR01MB6326DDE9C2F390EA3F0F444EC2662@OSQPR01MB6326.apcpr=
d01.prod.exchangelabs.com>
>   Link: https://lore.kernel.org/all/OSQPR01MB6326DDE9C2F390EA3F0F444EC266=
2@OSQPR01MB6326.apcprd01.prod.exchangelabs.com/
>
> Ze Huang <ze.huang@oss.qualcomm.com> independently tested that prerequisi=
te
> with GCC 16.2.1 and Clang 23.1.3 and supplied a Tested-by tag in this rep=
ly:
>
>   Link: https://lore.kernel.org/all/DMCBQSJ0B22A.2TDXAXPJNPZL2@oss.qualco=
mm.com/
>
> Validation on Torvalds master 21a7f44fd076:
>
> - CONFIG_RISCV_ISA_V=3Dy, CONFIG_KVM=3Dm: full Image + modules build;
> - CONFIG_RISCV_ISA_V=3Dn, CONFIG_KVM=3Dm: full Image + modules build;
> - lifetime, ONE_REG and partial-fault tests pass with the fast path disab=
led
>   and enabled;
> - nested KVM/RVV smoke passes 3/3 with the fast path enabled;
> - the smoke trace recorded 785 owner hits, 784 CSR-only restores and eigh=
t
>   conservative full fallbacks, with no trace-buffer overwrite;
> - no emergency, alert, critical or error messages were present in dmesg.
>
> Development note: OpenAI Codex was used in an extended interactive sessio=
n to
> assist with source analysis, implementation and selftest drafting, experi=
ment
> orchestration, patch review and changelog preparation. The prompts focuse=
d on
> modeling per-hart ownership as a cache-validity problem, enumerating Vect=
or
> register invalidation boundaries, reproducing partial KVM_SET_ONE_REG wri=
tes
> and reviewing the resulting patches. The build and runtime results above =
were
> collected from the stated test environment rather than inferred by the mo=
del.
>
> The nested QEMU result demonstrates functional behavior and event counts =
only;
> it is not presented as a performance result. Hardware performance measure=
ment
> remains future work.
>
> Feedback is especially welcome on whether the generic invalidation callba=
ck is
> an acceptable RISC-V Vector/KVM boundary, whether the default-off module
> parameter is useful for the first version, and whether the behavior patch
> should be split further after the interface direction is agreed.
>
> Xiaochun Yu (3):
>   riscv: vector: Add a guest owner invalidation hook
>   RISC-V: KVM: Preserve guest Vector state across vCPU put/load
>   KVM: riscv: selftests: Add Vector owner regression tests
>
>  arch/riscv/include/asm/kvm_host.h             |   4 +
>  arch/riscv/include/asm/kvm_vcpu_vector.h      |  54 +++-
>  arch/riscv/include/asm/processor.h            |   1 +
>  arch/riscv/include/asm/vector.h               |  31 +++
>  arch/riscv/kernel/kernel_mode_vector.c        |  38 +++
>  arch/riscv/kvm/trace.h                        |  98 +++++++
>  arch/riscv/kvm/vcpu.c                         |  54 +++-
>  arch/riscv/kvm/vcpu_vector.c                  | 252 +++++++++++++++++-
>  tools/testing/selftests/kvm/Makefile.kvm      |   3 +
>  .../kvm/riscv/vector_owner_fault_test.c       | 147 ++++++++++
>  .../kvm/riscv/vector_owner_lifetime_test.c    | 127 +++++++++
>  .../kvm/riscv/vector_owner_onereg_test.c      | 191 +++++++++++++
>  12 files changed, 976 insertions(+), 24 deletions(-)
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_fault_=
test.c
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_lifeti=
me_test.c
>  create mode 100644 tools/testing/selftests/kvm/riscv/vector_owner_onereg=
_test.c
>
>
> base-commit: 21a7f44fd0765fcc5194130b28767786eba1d1e7
> prerequisite-patch-id: 370f0468ecd4354950ab075162058e4b7c31768b
> --
> 2.43.0

We need more reviews on this one. Can you please have a look at this series=
 ?

Regards,
Anup
