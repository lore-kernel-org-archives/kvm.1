Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695827;
	b=osDMaAHnHnN9gWHfn/wSwrs3SC4wkvsPvPzGTDaVWaw05/NLNevaaGaH+YJJlnK8NQcl
	 WdDStKKsY6E1Z2aVd6xZrnR2tWZqidd31WfvOss7KOJnI6UEW/y8FFvlNcZS1X8uzNCeF
	 LcHEsEZwJE4r4qQqufk+3Peex3KkBWsGgqRj5qXdTwINORylLlNvOEhMK/NPmH6yju7tk
	 wp57I6twQeiQh5q8H8OIhlh2R2XWqGHC+BSvTeTCxz23nUU9XRkDN03MiGcYyK2kW1J7v
	 twMuqJRno1SNa6vUalmKLpr8YhtPGMOZ+D7p6YUo5aNt4DrqSKiayJ1Kb9K+uK2vMDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CSUV+pGpVkJTpUeM8CPWqhbhA2Vpr/5ZBQXywSMvILw=;
	b=L3AoZzDom+tBp4rn2CbIc0OI3DWrq00HboUOhl1ifDyq7cdrdDx7RgXxWWU2w7h+cW90
	 sbGw42ZU1fr9jT5Pvd8Jy7xJrxppMB3CNj/+crPe0GQR80UVdhOPVX2xIU6HCpF6AIXHZ
	 wz28d3o/z+8iZZ6KrqTs2CVGtTiJtMgEB31myLOfVAYgbDqhCLsV5Ltnlfsh0Wa4+xlE3
	 wzQYTWhfPqejcL7KWooWlvYorFbNpRf6gsZEan+RrrSMrF6pMmEhb0KiAobcOKvQ9DZS1
	 NbsSyWy+dlUahlZSVfbFFVbXfL6lUk8moTWjAdVXtKR6YVSplUzSNpZ5lIbIQXrDUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5+G+PqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F164C606A68F
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 15:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5+G+PqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B801B1F00AE8;
	Sat, 19 Dec 2026 15:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695826;
	bh=CSUV+pGpVkJTpUeM8CPWqhbhA2Vpr/5ZBQXywSMvILw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a5+G+PqThUirgIquF4cDFsYxH+YzC3rI8slIBssJRo3Qgkwh0Uvzmp3cETEo5BC8g
	 GpdS/Q0R+6haFQwB4s/2USUizF5JX8Do6FDv9lkUT6IJdJUW2MVdRbVWByrnupLrWL
	 JYj8nRAxBYmrETxvRCZay3mRbXFquWgbdzZ+lMSfiCVV2lKBHiR5M3C4nNSLoqJEnJ
	 eDhjWFIcZxSHdNg8YxCkC06aXlEWZokAK5WwDByl87fZbaQh7+rqqNfrfmVYoZJFJl
	 xI5rFtHdpodXP5xUsslDI7f0sIw/koaEYp48T088k6NrBUdfGTZdbxXfMdBcasyZl5
	 GgHoeRhO76iJA==
Message-ID: <sashiko-outbox-279632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: selftests: Test nested VM-Entry checks on the
 HLT activity state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261219154622.4082832-3-amirmohammad.eftekhar@cispa.de>
References: <20261219154622.4082832-1-amirmohammad.eftekhar@cispa.de>
 <20261219154622.4082832-3-amirmohammad.eftekhar@cispa.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:57:06 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] KVM: selftests: main() skips ss-dpl3/nmi by default and
  ignores bad argv[1]
- [Medium] KVM: selftests: alarm(3) EINTR timeout falsely passes ARM_NMI
  in main()
- [Low] KVM: selftests: main() ignores non-EINTR error returns from
  __vcpu_run()
- [Low] KVM: selftests: unsynchronized SIGALRM/EINTR handling around
  __vcpu_run()
- [Low] KVM: selftests: UCALL_ABORT in main() drops guest assert
  diagnostics
- [Low] KVM: selftests: ARM_NMI cannot distinguish NMI delivery from
  l2_guest_code()
- [Low] KVM: selftests: redundant EXIT_REASON_INVALID_STATE and VMX
  magic constants
--

commit 35362843d4d0889200b390a13129796d89b1808d
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

KVM: selftests: Test nested VM-Entry checks on the HLT activity state

This commit adds a new x86 KVM selftest that enters L2 in the HLT
activity state with SS.DPL=3D3, with an injected #UD, and with an injected
NMI as a control case.

> diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c =
b/tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c
> new file mode 100644
> index 0000000000000..75a3c0a1a517d
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/vmx_nested_hlt_entry_test.c
> @@ -0,0 +1,125 @@

[ ... ]

> +#define INTR_NMI		(0x80000000u | (2u << 8) | 2)	/* valid, NMI, vector 2 =
*/
> +#define INTR_UD			(0x80000000u | (3u << 8) | 6)	/* valid, hard exception=
, #UD */
> +#define EXIT_REASON_INVALID_STATE	33

[Severity: Low]
Could this drop the local EXIT_REASON_INVALID_STATE definition and reuse
the existing header constants?

EXIT_REASON_INVALID_STATE is already defined in asm/vmx.h (included via
vmx.h).  Similarly, vectors 2 and 6 duplicate NMI_VECTOR and UD_VECTOR,
and 0x80000000u in main() duplicates EXIT_REASON_FAILED_VMENTRY from
vmx.h.

[ ... ]

> +static void l2_guest_code(void)
> +{
> +	vmcall();
> +}
> +
> +static void l2_nmi_handler(struct ex_regs *regs)
> +{
> +	vmcall();
> +}

[Severity: Low]
Is ARM_NMI able to distinguish NMI delivery from KVM dropping the NMI and
entering L2 directly at l2_guest_code()?

Both l2_guest_code() and l2_nmi_handler() execute only vmcall(), and
main() only checks EXIT_REASON_VMCALL.  Having l2_guest_code() call
GUEST_FAIL() (or setting a flag in l2_nmi_handler()) would ensure the
NMI handler actually ran.

[ ... ]

> +int main(int argc, char *argv[])
> +{
> +	const char *name =3D argc > 1 ? argv[1] : "ud";
> +	enum arm arm =3D !strcmp(name, "ss-dpl3") ? ARM_SS_DPL3 :
> +		       !strcmp(name, "nmi") ? ARM_NMI : ARM_UD;

[Severity: Medium]
Does defaulting to "ud" when argc =3D=3D 1 cause automated kselftest runs to
skip the ss-dpl3 and nmi cases?

Makefile.kvm adds this test to TEST_GEN_PROGS_x86, so make run_tests
invokes it with no arguments and only ARM_UD ever runs, leaving the
SS.DPL=3D3 check and NMI control untested.  In addition, any unrecognized
argv[1] silently falls through to ARM_UD while logging the bogus name as
passing.

Running all three arms by default when no argument is given (each in a
fresh VM) and failing on unknown arguments would cover all cases.

[ ... ]

> +	sigaction(SIGALRM, &sa, NULL);
> +	alarm(3);
> +	r =3D __vcpu_run(vcpu);
> +	alarm(0);

[Severity: Low]
Can the SIGALRM from alarm(3) be lost before __vcpu_run() enters the
kernel?

main()
  alarm(3)
  <SIGALRM>
    on_alarm()               /* empty; immediate_exit stays 0 */
  __vcpu_run(vcpu)           <-- blocks forever if L2 halts

Because on_alarm() is empty, it does not set
vcpu->run->immediate_exit =3D 1 (which kvm_arch_vcpu_ioctl_run() checks on
entry to return -EINTR).  Also, without a volatile sig_atomic_t flag set
by on_alarm(), any unrelated signal causing EINTR is misclassified as L2
halting.

> +	if (r && errno =3D=3D EINTR) {
> +		/* L2 was entered and halted: the entry was accepted. */
> +		pr_info("%s: entry ACCEPTED (L2 halted)\n", name);
> +		TEST_ASSERT(arm =3D=3D ARM_NMI, "%s: KVM accepted an entry the SDM for=
bids", name);
> +		return 0;
> +	}

[Severity: Medium]
Should an EINTR timeout while L2 remains halted be treated as a failure
for ARM_NMI as well?

With INTR_NMI valid in VM_ENTRY_INTR_INFO_FIELD, nested_vmx_run() must
not halt L2; it should wake L2, deliver the NMI to l2_nmi_handler(), and
exit to L1 with EXIT_REASON_VMCALL.  Returning 0 here lets a broken
HLT-entry wakeup path pass after the 3-second timeout.

> +	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);

[Severity: Low]
Does main() mask non-EINTR failures from __vcpu_run()?

Unlike vcpu_run(), __vcpu_run() leaves error checking to the caller.  If
KVM_RUN fails with another errno, this falls through and reads a zeroed
or stale vcpu->run->exit_reason instead of asserting !r with the ioctl
error.

[ ... ]

> +	case UCALL_ABORT:
> +		/* L2 took the injected event through the shared IDT. */
> +		TEST_FAIL("%s: KVM accepted the entry and delivered the event to L2", =
name);

[Severity: Low]
Should this call REPORT_GUEST_ASSERT(uc) so guest assertion and
exception details are not discarded?

L1 setup helpers, vmlaunch() VM-Fail checks, and route_exception() all
report via UCALL_ABORT, so hardcoding this message drops the actual file,
line, or exception vector and misattributes L1 failures to L2 event
delivery.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219154622.4082=
832-1-amirmohammad.eftekhar@cispa.de?part=3D2
