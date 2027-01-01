Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835398;
	b=P8ZIgvuN3uo6Rbw6shnmsHRZWKUhl/X9qPXwAmjgU+RcajqOvFQQNCGJee+LMCw2IYPU
	 k5vcWRSny8XHi+M2inhKk3Fmlw6RrKYKyci5oUtlH393WlRPySYMKKTMtN+hT4Ekvjh8Y
	 Hy7Fno17cTV4BAV4AUYV3qAXUlnVq5pcD+VCifA/hl+8tl0YMMWPJLlr/FPdDXXvAcCGH
	 z6iZBl2AVOcbb2DwGgi2/z/bNDB6megxLbi1lg6BVuLTbO+QNfogjlpiqw+iSohAgy1Ip
	 oWRDqUBvs5J6nQ8rzLXE0nrb4VZaTM12IQ+DUtn4Ss3Xf0u18EpR/w1BGP+zEJv9inA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835398;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NGE4mgZ0UYx/gfhRZW3SWsApNfdswtbCXaHQEwKBZlQ=;
	b=0TuC4l3lMuSX+IQh8tdsln9JyqkTzdH+nFwUeRtJQaT2+eJKsXYsaeTT4DRAYA0TjdAz
	 pX3ryqJ40GKPB4rg6ZnQ1TdGUjZ9bT7y9Xy1IiMS+ePQNZoT2X+PARwGnBUYje79AdpU3
	 XqwbNnV6sdd4ws5g2NZrXak04cBCAHHAsLGdG7d+KdouaX6ZWkktrg9NJDe7K5BwkE/1B
	 zuykIqzdK966xkTTdWtGGJ8SqsZTCWFi8kvlG3xuDR/zn2C6oS2/i/2xTadgqFnLzmDdI
	 iHPPQnchHvCj8oComcVm6q7k8ogbABGVKTVCGjXjMx0DXOcmIS5vQjbn8LwHhiYAAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=gTaac5BT;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624A6606A683;
	Fri,  1 Jan 2027 20:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624A6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=gTaac5BT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835393; x=1799094593;
	bh=NGE4mgZ0UYx/gfhRZW3SWsApNfdswtbCXaHQEwKBZlQ=;
	h=From:Subject:Date:Message-Id:To:Cc:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=gTaac5BTa3uJfquQFuOZxwAHaKuTZt5zrUBLMCurdlbf+Aog0gpuiIA+246Gxia8N
	 DssWgN8PHI5ZZoWsDoGgxMmXBqynFBiCIJJHN+Q+XFmBI5WlUyxgVEe+VhVKlZJSXU
	 U8NpVZYB7VBh8SkUa8VNt3C6sUWs5eAtYBP9sw8nG3cZZm/FEJyhkD/gxo1pDLAJqK
	 MmXgFYO0Jk0kZmdULZ2hzKq5rIeibnML6HTmIT8efA7Z3Rrq4Je8iaQ018cgqQ1Bnx
	 lN78n/ZoszrHGfrDTAP1VICneRFGKzRaR4iXVWKQdF2SQFA4eDzL4hTHofS7yW3jlK
	 fc6LzMzzLh/Pw==
X-Pm-Submission-Id: 4k1FmC0fHmz1DDL0
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: [PATCH v3 00/12] KVM: nVMX: Supervisor shadow-stack control for
 nested EPT and CET with eVMCS
Date: Fri, 01 Jan 2027 21:28:59 +0100
Message-Id: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23MQQ6CMBCF4auQrq1pKy2VlfcwLqQzwGzAdLBqC
 He3sNLo8r3k/2bBGAlZ1MUsIiZiGoc8DrtChP46dCgJ8hZGGaeNKuWAPCFIZpaqOnoECCVYL3J
 wi9jSc8POl7x74mmMr81Oen3/MklLJW0FqFxrfWOaU8Q784O6fRghc6uVzGfvvnqTe2816ICuL
 bX/6ZdleQOKMB+t6QAAAA==
X-Change-ID: 20261204-nested-sss-0798eddc4d58
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 Nathan Sawyer <nathan@nathan2.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=21409;
 i=dennis@reusswig.codes; h=from:subject:message-id;
 bh=W/tEObWdDA+6Y3XrXciKuOqRponvF91DsDCn8KA7w38=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAyukDQoUi08ewR0HYDCPUuskFVBMgwJK1ho4
 sJMTyclFIuJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMrgAKCRBgbnKEZUxr
 gtU5D/0TEX8pusJ5xVfHMIr2ViiRJ8t/2+KN2ZaJcDUNgOk/8k1hcGFAB3wzhP/UWRwTFOLM5RH
 K8ZriKXb9h8LF33s4JLVc6P0HR5KkqR5MONat9wi/8ogx3vDKje7zp+nm32tt/Uji3M82uNAokS
 dUKUjzh098p9aoshzelZzrqBdw6TX8+TCszHWbcEJ1umVGl73hXCCpJfo0s4urKR/MrtJv7p9aO
 wmnF7ped7Pl1lPj+Me5be6v9PDJACc2tqn2lXNkJRF5RmoZGY+loR1aOXDv+s15f8TF6URWok3j
 vLKwM6cGHvtfMYGIzx307oSD+vlWMi1wA23mQyu9uuFNANs/n+lGl/Ch5VUzOB0HRyClNITefRC
 VRcbxexDdUGugX0sByYXyJAtLeICMmz9pmGiDRvumLTkxkc/WMqlyLRno0cjDPRgaSt3LgnGNTI
 z9MPIHQxdLy/WnvpdgNF+GxFKMYKviFPINo37B14vescCM1FOJmmStEeuuMGmSHPWf3irZ0SFyY
 KTGpoxuC4BRCrMiiyKP7CblpFLYvFQ0pHkw9L5AOvzs//WmkfCHLzVfsWcczo/gewFNFjkcMt5s
 egL7xeILEUM4qdrZ0a40qYrbcQTPPJIAOmbOEbg7SPXHcbQ2kqU5SV1hZ+v3FFCXZhyxHvC33Tc
 7VLS3fEMf8YanRw==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Since 7.2, Windows 11 guests with Hyper-V enabled (virtualization-based
security, HVCI, Credential Guard, WSL2) do not boot on Intel hosts.
They end in Automatic Repair [1][2].  Proxmox VE hides MBEC from L1 for
older machine versions to avoid this [4].

The trigger is commit 606ddbfb4c02 ("KVM: nVMX: advertise MBEC to
nested guests").  Hyper-V appears to enable CET for its guests only
when it is offered MBEC (or GMET on AMD).  Without the series, Windows
boots with vmx-mbec=off, and also with MBEC but without CET
(cet-ss=off,cet-ibt=off).  With CET, Hyper-V needs two things that KVM
does not provide to L1:

1. Supervisor shadow-stack control for EPT (IA32_VMX_EPT_VPID_CAP bit
   23, EPTP bit 7, EPT bit 60).  KVM never advertised it.

2. The VM-entry and VM-exit controls that load CET state.  KVM offers
   them, but with the enlightened VMCS nested_evmcs_filter_control_msr()
   removes them, and KVM does not copy the CET fields of the eVMCS.

This matches the report, where vmx-mbec=off boots and hv-evmcs=off alone
does not.  AMD hosts are not affected.  Windows with VBS and GMET boots
on 7.2 and on kvm-x86/next on a Zen 3 host.

Which patches a configuration needs:

- Without enlightened VMCS: patches 2 to 8.
- With enlightened VMCS (hv-evmcs, or implicitly via hv-passthrough):
  patches 1 to 8.

Patch 1 is first because it is small and independent of the MMU work.
On its own it does not make Windows boot.  It carries a Fixes tag
because it is half of the fix for eVMCS users.

The series:

- Patch 1 lets L1 use the CET entry/exit controls and fields with
  eVMCS.
- Patches 2 and 3 prepare the guest page walk and the permission
  bitmasks, as Paolo suggested in his review of v1.  They do not change
  what KVM does.
- Patch 4 moves the A/D tracking type of TDP SPTEs from bits 60-61 to
  bits 56-57, because the CPU uses bit 60 as the supervisor
  shadow-stack permission when EPTP bit 7 is set.
- Patch 5 passes the shadow-stack bit of EPT violations to the MMU as
  PFERR_SS.  Paolo pointed out in the report thread that KVM did not
  translate it.
- Patch 6 makes the MMU treat bit 60 like the writable bit (write
  protection, unsync, dirty logging, TLB flushes), since it lets the
  guest write the page with shadow-stack accesses.
- Patch 7 implements supervisor shadow-stack control for nested EPT in
  the permission bitmasks and the guest page walk.  In EPT violations it
  sets exit qualification bits 13 and 14, which tell L1 why an access
  was denied.
- Patch 8 sets bit 23 of IA32_VMX_EPT_VPID_CAP for L1, where Hyper-V
  looks for the capability, and accepts EPTP bit 7 from L1.
- Patches 9 to 12 add selftests.  They cover the SSS rules of the walker
  and of KVM's shadow pages for L1 huge pages, MBEC supervisor and user
  fetches, and the VMX capabilities that L1 needs for CET with MBEC,
  with and without eVMCS.  The last one fails without the series.

With CET, Hyper-V does not boot unless KVM offers supervisor
shadow-stack control.  It never turned the feature on in my runs,
though: bit 7 was clear in every EPTP that it gave to KVM, with and
without eVMCS.  KVM can only offer the feature if it also implements it,
which patches 2 to 7 do.  The Windows boots therefore test that the
feature is offered and that the eVMCS part works.  The selftest of patch
10 sets EPTP bit 7 and tests the permission checks.

v1 had a bug with L1 huge pages, found by Sashiko.  If L1 mapped the
same huge page twice and set bit 60 in only one of the mappings, KVM
used the same 4K shadow pages for both.  L2 could then make supervisor
shadow-stack accesses through the mapping without bit 60.  This is fixed
since v2, and the selftest of patch 10 covers it.

The v2 fix for it introduced a WARN that L1 could trigger, also found by
Sashiko.  Once dirty logging is enabled, KVM splits a huge shadow SPTE
into smaller ones.  v2 passed the access to __rmap_add() without the bit
60 permission there, although the role of the new shadow page had it,
and KVM warned about the difference.  In v3 the permission is part of
role.access, which the split already passes.  The selftest of patch 10
covers this too.

The VMM has to pass bit 23 of IA32_VMX_EPT_VPID_CAP to L1.  QEMU drops
EPT capability bits it does not know, so Windows still fails to boot
with QEMU 11.1.4 and this series.  The QEMU patch at [5] adds the
property "vmx-ept-sss", which depends on cet-ss and passes the bit on.

Testing, base kvm-x86/next 692aec42b449 vs the series:

Intel Core i7-13700K, QEMU 11.1.4 with the property added, OVMF
2025.11 with Secure Boot, swtpm 0.10.1, -cpu host:
- Windows 11 Pro 25H2 (26200) with VBS and HVCI does not boot on the
  base.  With the series it boots with eVMCS on and off.  With eVMCS on,
  it also came back from 2 of 2 reboots inside the guest, ran 10 minutes
  of load without a stall, and ran Alpine in WSL2.  With an unmodified
  QEMU it still fails, as expected.
- Windows 11 Enterprise evaluation (26300) does not boot on the base
  either.  With the series it runs with Credential Guard and HVCI, with
  eVMCS on and off.  With eVMCS on, both were still running after 2 of 2
  reboots inside the guest.
- Under load, Windows answers as fast as on the base.  I compared both
  kernels with CET off, because the base does not boot Windows with it.
  In 4 runs of 5 minutes each, 6 of 304 SSH logins took more than 5
  seconds on the base, and 3 of 302 with the series.
- A Linux L1 runs the KVM selftests and boots an L2.
- I ran all 94 x86 selftests with default parameters, and with each of
  the kvm_intel parameters ept=0, mbec=0, enable_apicv=0 and eptad=0.
  None failed with the series.  Only the new tests of patches 10 and 12
  give different results on the base.
- kvm-unit-tests give the same results with and without the series, and
  none failed.  I ran the vmx group with the same parameters, and all
  64-bit and 32-bit tests with default parameters and with ept=0.  With
  ept=0 KVM walks the page tables of the guest itself, so smap, access
  and access_fep then test the code that patches 2, 3 and 7 change.
- A kernel with KASAN, PROVE_LOCKING and DEBUG_ATOMIC_SLEEP ran the
  nested, MMU and Hyper-V selftests, all x86 selftests with eptad=0, and
  Windows with 2 reboots.  It reported one problem, a lockdep "Invalid
  wait context" in xen_shinfo_test.  The base reports the same.
- L2 fetches in supervisor and user mode fault under MBEC as L1
  configured them, with and without the series.
- Supervisor shadow-stack accesses that L1 forbids cause EPT violations.
  This also works if L1 maps the same 2M region twice and sets bit 60 in
  only one of the leaves, which v1 got wrong, and after L1 clears bit 60
  in a 2M leaf that L2 has used.
- If KVM splits a huge shadow SPTE with bit 60 for dirty logging, L2
  keeps its access and the kernel does not WARN.  v2 did.
- A shadow-stack read (RET) from a page that was never written
  completes, while v1 faulted forever.
- Shadow-stack writes show up in the dirty log, also after it was
  fetched and cleared.
- With eptad=0 the CPU does not set Accessed flags, so KVM removes the
  permissions of an SPTE to notice the next access.  Patch 6 also clears
  bit 60 then.  The selftests do not reach this code.  I changed a copy
  of the selftest to mark the shadow-stack page idle between two pushes
  of L2.  A kprobe showed that KVM cleared bit 60, and the second push
  still worked.

I simplified patch 6 and extended the selftests of patches 10 and 12
after these runs.  With the final code I repeated all x86 selftests with
default parameters, the tests of patches 10 to 12, nested_dirty_log_test
and dirty_log_page_splitting_test with default parameters and with
eptad=0, and the Windows boot with eVMCS.  The kernel with KASAN and
PROVE_LOCKING ran these five tests again as well.

Without the series L1 cannot enable supervisor shadow-stack control at
all.  The bug in 7.2 gave L2 fewer permissions than L1 wanted, and L2
could not use it to bypass the EPT permissions of L1.

AMD Ryzen 5 5600G (Zen 3), unmodified QEMU 11.1.4.  AMD uses most of the
MMU code that the series changes, so I looked for regressions:
- Windows 11 Pro 25H2 (26200) with VBS, HVCI and GMET boots with and
  without the series.  With the series it also came back from 2 of 2
  reboots inside the guest and finished 10 minutes of load.  In 4 runs
  of 5 minutes each, 17 of 219 SSH logins under load took more than 5
  seconds on the base, and 18 of 224 with the series.
- All x86 selftests give the same results with and without the series,
  with default parameters and with each of the kvm_amd parameters npt=0,
  gmet=0 and avic=1.  Two tests fail on both kernels.
  nested_x2apic_test fails with avic=1.  hyperv_tlb_flush sometimes
  fails with npt=0, in 15 of 200 runs on the base and in 14 of 200 with
  the series.
- nested_tsc_scaling_test fails on this machine while chrony corrects
  the host clock.  With chrony stopped, it passed 50 of 50 runs on both
  kernels.
- All 64-bit and 32-bit kvm-unit-tests give the same results with and
  without the series, with default parameters and with npt=0.  la57 and
  svm_unsupported_instruction_intercept_test fail on both kernels.
- The kernel with KASAN and PROVE_LOCKING ran the nested, MMU and
  Hyper-V selftests, also with npt=0, and Windows with 2 reboots.  It
  reported nothing.

The AMD runs used the code before the last changes too.  With the final
code I repeated all x86 selftests with default parameters there, with
the same results.

Panayotis tested v2 with eVMCS.  With hv-evmcs off, Windows with VBS and
MBEC uses APIC virtualization for its guests and stalls under load, for
minutes at a time [6].  This is a separate bug that exists without the
series.  I looked into it on the previous base, cbe54fc3462b, with an
earlier state of v3, and have not repeated these runs on the new base.
The kernel without the series stalled the same way.  I had to turn CET
off there, because it cannot boot Windows with CET.  With Maxim's nested
posted interrupt series [7] on top, the stall went away in 2 of 2 runs.
Its first patch alone did not help.

Not tested:
- Windows Sandbox.
- The dirty logging part of patch 6 with PML, the log of written pages
  that some CPUs keep themselves.  KVM only calls __rmap_clear_dirty()
  if the CPU has PML, and neither of my CPUs does.  The function now
  calls spte_write_protect(), which the tests do use without PML.
- KVM as a guest of Hyper-V.  KVM uses the list of eVMCS controls that
  patch 1 extends there too, so it can then offer CET to its own guests
  if Hyper-V provides the controls.
- The host lockup that was reported on a Xeon 6426Y while testing the
  MBEC series [3].  It did not happen on my hardware.
- The TLB flush for which patch 6 sets the MMU-writable bit in SPTEs
  with bit 60.  It needs a race between dirty logging and
  write-protection for shadow paging, which the selftests cannot force.

There is no Cc: stable, because the series changes the SPTE layout and
is large for a backport.  If you prefer a minimal fix for 7.2.y, I am
happy to prepare one.  It could, for example, stop offering MBEC to L1
if KVM cannot offer supervisor shadow-stack control.

Nathan Sawyer has a prototype of supervisor shadow stacks for nested SVM
and would like to base it on the MMU changes in this series [8], so I
added him to Cc.  Nathan, I can also test your patches on my Zen 3
machine if you want.

Thanks to Panayotis Katsaloulis for the report and for testing, and to
Paolo for the PFERR_SS pointer and the review of v1, which made the MMU
part much simpler.

Happy new year, everyone!

[1] https://lore.kernel.org/kvm/58dcd595e3187d335e103a042d196cb7@panayotis.com/
[2] https://bugzilla.suse.com/show_bug.cgi?id=1277716
[3] Earlier report while testing the MBEC series (Xeon, host lockups,
    -cet-ss,-cet-ibt workaround): https://lkml.iu.edu/2605.2/05048.html
[4] Proxmox mitigation hiding MBEC from L1 for older machine versions:
    https://lore.proxmox.com/all/20260713124025.121154-4-f.ebner@proxmox.com/
[5] https://lore.kernel.org/r/20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes
[6] https://lore.kernel.org/kvm/227b820546d234e33aa49d40a6a5b293@panayotis.com/
[7] https://lore.kernel.org/kvm/20261125155819.408795-1-mlevitsk@redhat.com/
[8] https://lore.kernel.org/kvm/20261231191341.2875-1-nathan@nathan2.com/

---
Changes in v3:
- Rebase to kvm-x86/next 692aec42b449.
- Two new patches come after patch 1, so v2 patches 2 to 10 are now
  patches 4 to 12.  The entries below use the new numbers.
- Patches 1, 4, 5, 8 and 9: no code changes.  Patches 4 and 5 have
  small corrections in comments, and patch 9 aligns the new VMCS fields
  like the others.
- Patches 2, 3 and 7: follow Paolo's review of v1.  The permission
  bitmasks now check supervisor shadow-stack accesses, with an index of
  their own (KVM_PF_*) and 32 entries of 32 bits.  The switch to 32 bits
  is in patch 3, so that patch 7 only adds the new check.  This replaces
  walker->sss_access and gpte_sss_access().  ACC_EPT_SSS_MASK is now
  ACC_SSS_MASK and part of pte_access.
  https://lore.kernel.org/kvm/20261211181122.1179653-1-pbonzini@redhat.com/
- Patch 7: the helper for the access of a leaf gPTE takes the whole
  walker.  FNAME(sync_spte) and FNAME(prefetch_gpte) use the active
  walker again, because commit 2247795ea6ae ("KVM: x86/mmu: Don't sync
  cached roots created for a different MMU context") made sure that its
  settings match the shadow page.  This also covers the A/D setting,
  where Sashiko found a mismatch in v2.
  https://lore.kernel.org/kvm/20261214100850.34619-1-pbonzini@redhat.com/
  https://lore.kernel.org/kvm/sashiko-outbox-252965@kernel.org/
- Patch 6: use the existing MMU-writable bit for bit 60 as well, and
  remove the software SPTE bit 59 (MMU-SSS) that v2 added for it.  When
  dirty logging clears bit 60, the TLB flush comes later, and until then
  a CPU can still write the page with the old permission.  If KVM
  write-protects the page for shadow paging in that time, MMU-writable
  tells it that it has to flush first.  v2 avoided this bit because
  fast_page_fault() makes SPTEs with MMU-writable writable again, but
  that function never handles the SPTEs of nested EPT.
- Patch 6: remove two special cases for bit 60 that v2 had but does not
  need.  __rmap_clear_dirty() now calls spte_write_protect(), which
  clears the bit together with the write bit.  make_spte() now always
  calls mmu_try_to_unsync_pages() before it sets bit 60, unless the old
  SPTE was writable.  That function checks whether the guest keeps page
  tables in the page, because KVM has to notice writes to those.
- Patch 7: replace role.sss_access with a fifth bit in role.access.
  This also fixes the WARN about mismatched access that L1 could cause
  in v2 when KVM splits a huge shadow SPTE.
  https://lore.kernel.org/kvm/sashiko-outbox-252972@kernel.org/
- Patch 6: also clear bit 60 when KVM tracks accesses without an
  Accessed bit.  KVM then clears the permissions of an SPTE, so that the
  next access faults and shows that the page is still in use.  v2 left
  bit 60 set there, so make_spte() treated the page as writable and
  could mark it dirty although L2 had not written it.
  https://lore.kernel.org/kvm/sashiko-outbox-252971@kernel.org/
- Patch 7: correct the limit in the comment for the shadow page role to
  a bit less than 2^14.
  https://lore.kernel.org/kvm/sashiko-outbox-252971@kernel.org/
- Patch 10: add a test for the WARN in v2.  It enables dirty logging so
  that KVM splits a huge shadow SPTE with bit 60, and then checks the
  taint flags of the kernel.  The RET at CPL 3 now has its own code
  page, because the test maps that page as user-mode code.  A new case
  checks that L1 sees a denied RET as a read.
  https://lore.kernel.org/kvm/sashiko-outbox-252968@kernel.org/
- Patch 11: read the code page before the fetch, so that the CPU checks
  the fetch with the MBEC setting of vmcs02.  A timeout ends the test if
  the fetch never completes.
  https://lore.kernel.org/kvm/sashiko-outbox-252961@kernel.org/
- Patch 12: exit with KSFT_SKIP if the host MSRs cannot be read, and
  read them on the current CPU.  Report the CET controls and supervisor
  shadow-stack control as separate subtests.  Fail if KVM does not offer
  MBEC with eVMCS, where the test passed without checking anything.
  https://lore.kernel.org/kvm/sashiko-outbox-252974@kernel.org/
- Link to v2: https://lore.kernel.org/r/20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes

Changes in v2:
- Patch 3: update the permission_fault() comment, EPT violations now
  provide the SS bit.
  https://lore.kernel.org/kvm/sashiko-outbox-248797@kernel.org/
- Patch 4: add the software SPTE bit MMU-SSS (bit 59), set with bit
  60, so that write-protection for shadow paging still flushes TLBs
  after dirty logging cleared bit 60; MMU-writable cannot be used
  because fast_page_fault() makes MMU-writable SPTEs writable.  Skip
  the second atomic in __rmap_clear_dirty() if bit 60 is clear.
  https://lore.kernel.org/kvm/sashiko-outbox-248811@kernel.org/
- Patch 5: add role.sss_access for direct shadow pages: v1 shared the
  4K shadow pages of L1 huge pages that differ only in bit 60.
  https://lore.kernel.org/kvm/sashiko-outbox-248812@kernel.org/
- Patch 5: fault in supervisor shadow-stack accesses under EPTP bit 7
  like writes, so that a shadow-stack read from a read-only host page
  (zero page, KSM, CoW) no longer faults forever.
  https://lore.kernel.org/kvm/sashiko-outbox-248809@kernel.org/
- Patch 5: FNAME(sync_spte) and FNAME(prefetch_gpte) use the EPTP bit
  7 setting of the shadow page, not of the active root.
  https://lore.kernel.org/kvm/sashiko-outbox-248812@kernel.org/
- Patch 7: add __vm_get_pte() and declare __tdp_map().
- Patch 8: new cases for huge pages with and without bit 60, bit 60
  cleared in a used huge page, shadow-stack reads from a never-written
  page (supervisor with and without EPTP bit 7, and CPL 3), and
  shadow-stack writes in the dirty log; TAP output.
  https://lore.kernel.org/kvm/sashiko-outbox-248798@kernel.org/
- Patch 9: user-mode instruction fetches, which also fail if MBEC is
  not enabled in vmcs02; TAP output.
  https://lore.kernel.org/kvm/sashiko-outbox-248803@kernel.org/
- Patch 10: take the expectations from the host's VMX capability MSRs
  and skip if they cannot be read; TAP output.
  https://lore.kernel.org/kvm/sashiko-outbox-248806@kernel.org/
- Link to v1: https://lore.kernel.org/r/20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes

---
Dennis Reußwig (12):
      KVM: nVMX: Allow CET entry/exit controls with enlightened VMCS
      KVM: x86/mmu: Simplify protect_clean_gpte() and fold it into its callers
      KVM: x86/mmu: Index the permission bitmasks with KVM_PF_* flags
      KVM: x86/mmu: Move TDP A/D tracking type to SPTE bits 56-57
      KVM: VMX: Report shadow-stack accesses in EPT violations as PFERR_SS
      KVM: x86/mmu: Handle the EPT supervisor shadow-stack bit like a write bit
      KVM: nVMX: Shadow supervisor shadow-stack control of nested EPT
      KVM: nVMX: Advertise supervisor shadow-stack control for nested EPT
      KVM: selftests: Add helpers for nested EPT shadow-stack and MBEC tests
      KVM: selftests: Add nested EPT supervisor shadow-stack test
      KVM: selftests: Add nested EPT mode-based execute control test
      KVM: selftests: Check VMX capabilities for CET in L2 with MBEC

 Documentation/virt/kvm/locking.rst                 |   4 +-
 Documentation/virt/kvm/x86/mmu.rst                 |   6 +
 arch/x86/include/asm/kvm_host.h                    |  26 +-
 arch/x86/include/asm/vmx.h                         |   5 +
 arch/x86/kvm/mmu.h                                 |  41 +-
 arch/x86/kvm/mmu/mmu.c                             | 153 +++--
 arch/x86/kvm/mmu/mmutrace.h                        |   5 +-
 arch/x86/kvm/mmu/paging_tmpl.h                     |  82 ++-
 arch/x86/kvm/mmu/spte.c                            |  31 +-
 arch/x86/kvm/mmu/spte.h                            |  41 +-
 arch/x86/kvm/vmx/common.h                          |   3 +
 arch/x86/kvm/vmx/hyperv_evmcs.c                    |  24 +-
 arch/x86/kvm/vmx/hyperv_evmcs.h                    |   6 +-
 arch/x86/kvm/vmx/nested.c                          |  51 +-
 arch/x86/kvm/vmx/vmx.c                             |   7 +
 tools/testing/selftests/kvm/Makefile.kvm           |   3 +
 .../testing/selftests/kvm/include/x86/processor.h  |   7 +
 tools/testing/selftests/kvm/include/x86/vmx.h      |  11 +
 tools/testing/selftests/kvm/lib/x86/processor.c    |  14 +-
 .../selftests/kvm/x86/vmx_nested_cet_caps_test.c   | 151 +++++
 .../selftests/kvm/x86/vmx_nested_mbec_test.c       | 233 +++++++
 .../selftests/kvm/x86/vmx_nested_sss_test.c        | 727 +++++++++++++++++++++
 22 files changed, 1468 insertions(+), 163 deletions(-)
---
base-commit: 692aec42b44998269c8c70b6160b127308bc9114
change-id: 20261204-nested-sss-0798eddc4d58

Best regards,
-- 
Dennis Reußwig <dennis@reusswig.codes>

