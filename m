Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000713;
	b=3cGlelxqtRzU3LZufEF+3EQpO5puBrKdRVDx+iZLZPuhDDNZrDLtn6dm79fW7SBCXIa4
	 QODs6AD9DQUG1Fm5eB39qtURreL4AacrL6en3ADinsrI4rdCvu9mkLHMVZP6VRPsONPMl
	 uBRa8Hq/cy72v6ZTfbTmf38TPNa84zDHwQspdEzgxGEMhFTaA2F1BsqjO6oKdYT927/Fu
	 aArSsidedP/yNMYC/pW3Of5UKLi3RH9B0yP0MHSemz0mgiEJ1F59Won5ZEZ6bsAW5a1bZ
	 Hoiu9gA8sBPuyyGAg2gYW+Rv+1YMz2Q58u7+a5gfwQTNNjdcdB9nXh44eKgqDJb3jQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=fMOtdvkVFB6kyS2FtQVfDWS2ac9oAVVBIKPKhcp4K4M=;
	b=P6dAZzmxU7n4XjsjT22JLAy9jSuR2iNV6iOeysbtUdvgOl+qagICF6vNztqHP3zz2tkQ
	 NJJj+k11AKyGQFGkKJuwUAYUy+1270rZaOK5F/1SE/N5n3lF6IaEIOSb+WJbD6AgH/V+c
	 lLEN5llgBmzW42CVrhdpY4mbWaOAr4p1ABc94JVx1atA41Afikbr4VLmHtT96DA4r50gx
	 wZlX2yjsHU3QuIuXHbB51kpuDbXc3BlPS/19ED6h5YGNyzx/YVOgy7+IkWEmw/qIlog6Z
	 J8TIAM9nRoB46DO8E+SkncsP38rcMUwarL7kl910aR5acH2ddfcjfGsJ+Tz6BkHKA9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="BqV/JvVt";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD869606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 04:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD869606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BqV/JvVt
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso2042951c88.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 20:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798000712; x=1798605512; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fMOtdvkVFB6kyS2FtQVfDWS2ac9oAVVBIKPKhcp4K4M=;
        b=BqV/JvVtSS1XYtvpLY38CsDAYfmbXiADwkBEVM7z0S/Q9o0kX4qYuS1njm9ud/pFT9
         6Jj4P9sb1PBg9iw903kc7W00p+JTSp6mPMP2NpMwTkFBhPyBBftFR4Wm5nBPh9i3OMw9
         v66yBtZ6SyTvjEqY8ey0OWrMfXdiehyKjx/dIiU33TxqTQoQgRL71DeytTWNVSBDjRa+
         tC+o3W+p4jxNBnW2C3bnomZwYytxta5fyOEqpvqfxsvWwysBe0c8r6bmiiFbpLrTKxkh
         GwyZt0tOMnkcNwAThs/TV7j4JoOUcDXrXFVmrvKwO6fEpvPiF9XkQoijuu1lzU/wDxBS
         PUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798000712; x=1798605512;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMOtdvkVFB6kyS2FtQVfDWS2ac9oAVVBIKPKhcp4K4M=;
        b=QhmuLel5hxOu5n6qJmY7rG9NYYHNVDwFUA0FhfSEPusO3+61HRsdDqKzrl76ijAnKA
         +bl7YyAQLnyG55JRj2uV3RD7Wsw5+0iC/tGY+Ge8eaBnO3+dT3z/VFC77omHhZTZmdPp
         iy10j7UIjh2rT9IVSkOf/xIwdmfwn0t/7+Nwv6HMFT2WZyO+cb6DQo+5U68f78Du4+tF
         91gF464AEiz/AiNnY699HZE1O2kwGciehHfbUOVDJVnj8amnmKlu5eCnQz9Cm3V6JMMB
         4pzQ6MakBBn2mFzvKFwbmHLuAA2ER1DAG12lG2SSkesrSRmTXxtnTZ3ocGg8mq20T/+1
         ZKag==
X-Gm-Message-State: AB4q+uHO6LbImV45MuMivqkSHcUiGJ9Ue0FXvASEoeMyb0AN9oRVBWty
	JG9HStQZ7jXscjeX2+V34A+i5jp5Jog5fwUhjW0kBjHdGxATBG643ceIChdQMtZGD/qcXko6TVh
	rX8UGJjJJH/Ir+r+b0Q==
X-Received: from dybse15.prod.google.com ([2002:a05:7301:490f:b0:38a:b2af:d47])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38b181e7552mr6269363eec.3.1798000711724;
 Tue, 22 Dec 2026 20:38:31 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:23 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-1-dingelish@google.com>
Subject: [PATCH 0/4] hw/i386/microvm: Keep PCIe MMIO64 below TDX/SEV attribute bits
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Sergio Lopez <slp@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Marcelo Tosatti <mtosatti@redhat.com>, 
	Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
	Yu Ding <dingelish@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes 64-bit PCIe MMIO window placement in microvm for Intel
TDX and AMD SEV/SEV-ES/SEV-SNP-based confidential virtual machines, as
well as guests with guest_phys_bits < phys_bits.

Currently, microvm enables host-phys-bits=on and places GPEX's 64-bit
MMIO window in the top quarter of [0, 1 << phys_bits). For example, in a
TDX guest with GPAW-52, it is [0xc000000000000, 0xfffffffffffff]. That
placement breaks 64-bit BARs in two cases:

1. guest_phys_bits < phys_bits (hosts limited to 4-level EPT/NPT, or
   -cpu ...,guest-phys-bits=48): the window lies above the highest GPA
   that KVM can map.

2. Confidential guests, where the topmost physical address bit is an
   "attribute" rather than an address bit (bit 51 on 52-bit hosts, bit
   47 on 48-bit hosts):
   - Intel TDX (GPAW-52 / GPAW-48): bit 51 (or 47) is the shared bit.
     KVM's tdx_emulate_mmio() clears it before forwarding the access to
     QEMU (e.g., 0xc000000000000 -> 0x4000000000000), so the access
     lands in unmapped space.
   - AMD SEV, SEV-ES and SEV-SNP (cbitpos=51 / 47): the C-bit is
     removed from physical_mask by the Linux guest in sme_enable(), so
     it cannot map the BARs at all.
   In both cases modern virtio-pci devices fail to probe with "device
   uses modern interface but does not have VIRTIO_F_VERSION_1"
   (-EINVAL). As a result, both virtio-net-pci and vhost-vsock-pci are
   unusable in microvm,pcie=on confidential guests.

Project Oak users have had this issue since 2024
(https://github.com/project-oak/oak/issues/5044). They rely on my stupid
workaround in system/physmem.c. This series addresses it with a few
minor changes:

- Patch 1 makes microvm prefer cpu->guest_phys_bits over cpu->phys_bits.
- Patch 2 adds an optional usable_phys_bits() callback to
  X86ConfidentialGuestClass and clamps the microvm window to it.
- Patch 3 implements it for TDX: 51 for GPAW-52, 47 for GPAW-48.
- Patch 4 implements it for SEV/SEV-ES/SEV-SNP (SevCommonState):
  MIN(phys_bits - reduced_phys_bits, cbitpos).

On pc/q35, the 64-bit PCI hole starts above RAM and BARs are allocated
by firmware, so we only change microvm here. Regular guests with
guest_phys_bits == phys_bits (or 0, the default under TCG) are not
affected, so the microvm ACPI tables in tests/data/acpi are unchanged.
microvm does not support cross-version migration, so no compat property
is needed.

Patches 3 and 4 depend on patch 2. For stable backports, the series
needs QEMU 9.1 or later, which introduced guest-phys-bits,
X86ConfidentialGuest and sev-common. For 9.1 to 10.0, which do not
support Intel TDX, patch 3 should be dropped.

Testing
-------

Guest: Linux 6.12 kernel and stage1 (initramfs) from the Project Oak
containers stack (https://github.com/project-oak/oak), booted with Oak's
stage0 firmware on microvm,acpi=on,pcie=on with virtio-net-pci (and
vhost-vsock-pci for the full Oak runs).

Intel Xeon Silver 4509Y (phys_bits=52), Linux 7.3.7 host, TDX module
1.5.06:
  - TDX GPAW-52 (-cpu host): window moved from
    [0xc000000000000, 0xfffffffffffff] to
    [0x6000000000000, 0x7ffffffffffff]; virtio-net-pci and
    vhost-vsock-pci probe, and the full Oak container workload boots
    including TDX quote generation.
  - TDX GPAW-48 (-cpu host,guest-phys-bits=48): td_info.gpa_width=0x30,
    window at [0x600000000000, 0x7fffffffffff]; same result.
  - Non-confidential KVM: -cpu host unchanged at
    [0xc000000000000, 0xfffffffffffff]; -cpu host,guest-phys-bits=48
    gives [0xc00000000000, 0xffffffffffff].

AMD EPYC 9124 (phys_bits=52, cbitpos=51), Linux 6.16.3 host,
-cpu EPYC-Genoa:
  - Before the series (096b0687e6), SEV (sev-guest, policy=0x1) and
    SEV-SNP guests both get the window at
    [0xc000000000000, 0xfffffffffffff]; virtio-net-pci BAR 4 is
    assigned at 0xc000000000000 and the probe fails with -EINVAL.
  - With the series and reduced-phys-bits=1, the window moves to
    [0x6000000000000, 0x7ffffffffffff]; with reduced-phys-bits=6, to
    [0x300000000000, 0x3fffffffffff]. In all four combinations (SEV
    and SEV-SNP, each with both values) virtio-net-pci probes and eth0
    comes up.

AMD EPYC 7601 (phys_bits=48, cbitpos=47), Linux 7.3.8 host, SEV
firmware 0.17.49, -cpu host:
  - Before the series (096b0687e6), SEV (policy=0x1) and SEV-ES
    (policy=0x5) guests with cbitpos=47,reduced-phys-bits=1 both get
    the window at [0xc00000000000, 0xffffffffffff]; virtio-net-pci
    BAR 4 is assigned at 0xc00000000000 and the probe fails with
    -EINVAL.
  - With the series and reduced-phys-bits=1, the window moves to
    [0x600000000000, 0x7fffffffffff]; with reduced-phys-bits=5, to
    [0x60000000000, 0x7ffffffffff]. In all four combinations (SEV and
    SEV-ES, each with both values) virtio-net-pci probes and eth0
    comes up.

Build and automated tests:
  - Each patch builds on its own (KVM-enabled x86_64-softmmu); a
    --disable-kvm build is also clean.
  - qtest bios-tables-test /x86_64/acpi/microvm* (7/7, including
    pcie) and qom-test /x86_64/qom/microvm pass.

Yu Ding (4):
  hw/i386/microvm: Use guest_phys_bits for PCIe MMIO64 when non-zero
  i386/cgs: Add usable_phys_bits() and use it in microvm
  i386/tdx: Implement usable_phys_bits() for TDX guests
  i386/sev: Implement usable_phys_bits() for SEV guests

 hw/i386/microvm.c                | 19 ++++++++++++++++++-
 target/i386/confidential-guest.h | 23 +++++++++++++++++++++++
 target/i386/kvm/tdx.c            | 12 ++++++++++++
 target/i386/sev.c                | 24 ++++++++++++++++++++++++
 4 files changed, 77 insertions(+), 1 deletion(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

