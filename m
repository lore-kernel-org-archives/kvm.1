Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597327;
	b=q2jiHrD/xiQTYoSJ9OeAaPng45IW7AKJWP00cxh1+2OGddlhA6lhLvM3il3Z7/LLZcjq
	 JfIXw60oJClFH3lDgHP/jGEp/NFG/0pKcC0Z0OjjwG6JehPBycYCA+KqGB60dJIblnLPA
	 GXVywlnwwJ5v2+Fzo6qvnpVDySuQJ82CDmV2TDR1Gx1p99cwnqN6gnBwHoIQQ8u9s/Kv3
	 K3Q+jK69ddhRKR+fIUt+Lc1vOlgEOlx7wzgOKwlOC3fy/zOXh1JVWTKV79YplPonTwd90
	 y8NoJA8293qY9uRGf4/FebT8C+zuSxZ44EG8yWtY9s63a9ccLapHICimj++NkBJsczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Xo4GxFq3DirFw6teVjTTdhmp7tH5e/soGxkxeLH+pck=;
	b=htT+CPiMwptFD4n/OWfsp8o7Iax1NWUvhGw19jqMfZxRt8S1FcQM5Pam6Cixrbl+1HP1
	 Wg/GclAgsYEvHojRneeQ9OyJIUPnEmYmOe81CkmHRNcwHCJsywuniaBU8TbA7rXEMfsxC
	 9/PO1upeTpYNwEK4YyBUezmYTgwkq6sXbYNYJsxo8LjSmQfCWxORi46JiJXUQBQw2XuFi
	 CHoXNjEKLNvXSrhoPJM7DRiwt9um4G4htrwLebjF7Q/bq7vgRCUFCqfYLPwCz6TCx2LCE
	 w6UFNbvSaCEKBAc2/Hrfqgy6A4NCWG1sccHXnP/t6t/Dj4h3Z/V5Urdz6h77EzKUtEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es8hpCc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBABA606A33A
	for <kvm@vger.kernel.org>; Sun,  6 Dec 2026 22:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es8hpCc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E6C1F00A11;
	Sun,  6 Dec 2026 22:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597327;
	bh=Xo4GxFq3DirFw6teVjTTdhmp7tH5e/soGxkxeLH+pck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Es8hpCc8w3brnbJc9LtxLGnXDHPu+5m9Oc7B59wx0J6YVpRBbWFlCM36fQoxNEEtR
	 S6gqXdBaPaYjyRjd4l+t9lTQK1tQKPoeAOYM8BiLspmGgD3yBKJ4gSud4WeZgq59o6
	 9TBUHeHoyNCum21F+3YWnB3MBpEafbeT2PK4c566TVdwGqsz+m1hwVagSjyGx/btJ5
	 go4V4brywb5xTm9gXvS4DEDTa6Xa8NSI2M9utMs9D/z0K1LaN+3Z6qdbrMs58AH6PF
	 g1GNNee7/Fnyxzk7ACwxJt1UOTz45h0hGlOwv27vevji2DUA3GiKOPKYl2jaIWDjbU
	 ffyxa6eUSRpsg==
Message-ID: <sashiko-outbox-252974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/10] KVM: selftests: Check VMX capabilities for CET
 in L2 with MBEC
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGVubmlzIFJldcOfd2ln?= <dennis@reusswig.codes>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261206-nested-sss-v2-10-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
 <20261206-nested-sss-v2-10-851d1ce6f418@reusswig.codes>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:48:47 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: selftests: ksft_finished() exits KSFT_PASS when all
  subtests skip
- [Medium] KVM: selftests: guest_code() guest-MSR guards mask
  regressions as PASS
- [Low] KVM: selftests: host_expectations() hardcodes /dev/cpu/0/msr
- [Low] KVM: selftests: silent skip of EPT SSS check in
  vmx_nested_cet_caps_test
--

commit dca9bc6c92896bd4761576496bcf18de2e48c5e1
Author: Dennis Reu=C3=9Fwig <dennis@reusswig.codes>

KVM: selftests: Check VMX capabilities for CET in L2 with MBEC

This commit adds a KVM x86 selftest checking that L1 sees the VMX
capabilities needed to run L2 guests with CET when MBEC is offered, both
with and without enlightened VMCS.

> diff --git a/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c b=
/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c
> new file mode 100644
> index 0000000000000..67e6f8f6ba8d2
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/x86/vmx_nested_cet_caps_test.c
> @@ -0,0 +1,140 @@

[ ... ]

> +static void guest_code(u64 expect_cet_ctls, u64 expect_sss)
> +{
> +	u64 ctls2 =3D rdmsr(MSR_IA32_VMX_PROCBASED_CTLS2);
> +	u64 ept_cap =3D rdmsr(MSR_IA32_VMX_EPT_VPID_CAP);
> +	u64 exit_ctls =3D rdmsr(MSR_IA32_VMX_TRUE_EXIT_CTLS);
> +	u64 entry_ctls =3D rdmsr(MSR_IA32_VMX_TRUE_ENTRY_CTLS);
> +
> +	/* Without MBEC, Hyper-V does not enable CET and nothing is required. */
> +	if (!((ctls2 >> 32) & SECONDARY_EXEC_MODE_BASED_EPT_EXEC))
> +		GUEST_DONE();
> +
> +	if (expect_cet_ctls) {
> +		__GUEST_ASSERT((exit_ctls >> 32) & VM_EXIT_LOAD_CET_STATE,
> +			       "MBEC offered but the VM-exit control to load CET state is not=
, exit controls 0x%lx",
> +			       exit_ctls);
> +		__GUEST_ASSERT((entry_ctls >> 32) & VM_ENTRY_LOAD_CET_STATE,
> +			       "MBEC offered but the VM-entry control to load CET state is no=
t, entry controls 0x%lx",
> +			       entry_ctls);
> +	}
> +
> +	/* Supervisor shadow-stack control needs advanced VM-exit information. =
*/
> +	if (expect_sss && (ept_cap & VMX_EPT_VPID_CAP_ADVANCED_VMEXIT_INFO))
> +		__GUEST_ASSERT(ept_cap & VMX_EPT_VPID_CAP_SSS,
> +			       "MBEC offered but supervisor shadow-stack control is not, EPT =
capabilities 0x%lx",
> +			       ept_cap);
> +
> +	GUEST_DONE();
> +}

[Severity: Medium]
Can these guest-MSR guards mask KVM regressions as a pass?

main() already checks SECONDARY_EXEC_MODE_BASED_EPT_EXEC via
TEST_REQUIRE(), and EVMCS1_SUPPORTED_2NDEXEC includes it.  Returning
GUEST_DONE() when L1 does not see MBEC makes main() report pass even if
KVM stops exposing MBEC to L1, such as under eVMCS.

Similarly, host_expectations() already requires
VMX_EPT_VPID_CAP_ADVANCED_VMEXIT_INFO on the host, and
nested_vmx_setup_secondary_ctls() clears VMX_EPT_SSS_BIT if it is absent
from L1.  Gating on the guest-read bit masks that failure mode as a pass.

[ ... ]

> +static bool host_expectations(u64 *expect_cet_ctls, u64 *expect_sss)
> +{
> +	u64 ept_cap, exit_ctls, entry_ctls;
> +	bool ok;
> +	int fd;
> +
> +	fd =3D open("/dev/cpu/0/msr", O_RDONLY);
> +	if (fd < 0)
> +		return false;

[Severity: Low]
Will opening /dev/cpu/0/msr fail unnecessarily when CPU 0 is offline?

msr_open() returns -ENXIO for an offline CPU.  Selecting an online CPU
with pin_self_to_any_cpu() or sched_getcpu() and formatting
/dev/cpu/%d/msr, as aperfmperf_test.c does, avoids skipping on hosts with
CPU 0 offlined.

[ ... ]

> +	ksft_print_header();
> +	ksft_set_plan(2);
> +
> +	if (!host_expectations(&expect_cet_ctls, &expect_sss)) {
> +		ksft_test_result_skip("without eVMCS: %s\n", no_host_caps);
> +		ksft_test_result_skip("with eVMCS: %s\n", no_host_caps);
> +		ksft_finished();
> +	}

[Severity: Medium]
Does calling ksft_finished() after skipping both planned subtests exit
with KSFT_PASS (0) instead of KSFT_SKIP (4)?

ksft_finished() counts ksft_xskip toward ksft_plan, so when the host MSRs
cannot be read (e.g. without CONFIG_X86_MSR) the binary exits 0 and
runner.sh reports the test as passed.  Checking host_expectations() before
ksft_print_header() with __TEST_REQUIRE() would exit with KSFT_SKIP.

> +
> +	run_test(false, expect_cet_ctls, expect_sss);
> +	ksft_test_result_pass("VMX capabilities for CET with MBEC, without eVMC=
S\n");
> +
> +	if (kvm_has_cap(KVM_CAP_HYPERV_ENLIGHTENED_VMCS)) {
> +		run_test(true, expect_cet_ctls, expect_sss);
> +		ksft_test_result_pass("VMX capabilities for CET with MBEC, with eVMCS\=
n");

[Severity: Low]
Does this silently skip the EPT supervisor shadow-stack check when the
host lacks VMX_EPT_VPID_CAP_SSS?

When the host has MBEC and SHSTK but not VMX_EPT_VPID_CAP_SSS,
host_expectations() sets expect_sss to 0 and main() still reports both
subtests as passed with no skip reason.  Splitting the CET controls and
EPT SSS checks into separate subtests would avoid a silent skip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-nested-sss=
-v2-0-851d1ce6f418@reusswig.codes?part=3D10
