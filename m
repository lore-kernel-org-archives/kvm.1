Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461172;
	b=CloPrVTvy+JJkVau6o6qqbuORM9PCN6oNZ/KlPfdDxj/XnzTOnnC6Fww49a+rnc1bMO0
	 tAUNPjQm02ejbW1MCgdOge9BkCj/rVu/IgTduJLG7no1QGCU78c/yUebQ6Ve3V+1CXX8j
	 yUFgTo6H8V/BZUgXsMU8BA17Y2FhxkZcv9KCKxIS60qiK3+LlKOFnQUomkpycKYbdL+eT
	 aMyKMdrak8pQhgu+J2kt3OQcEYbDvRmPWAgrpVqNrcR+lVOjDeiETJ0vMnM8sao01Au/s
	 JHv/PRzdu8Px7jAvXtxIEj5ftNDdNiuN8VlbFvcBKyjb/rnWqT8Rsqp/wRbSnVY/BgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=evPj3PjkwdiL3HMrGyc1e7C4lwDYQ8UGpGdKFxKcdcQ=;
	b=fP8FHvavEyzgRnq6WoYGwaNh5EAxGeGUW9qJYXMpMsvynpMmj26vURUqIzfP81ZexXUT
	 RmAY1ltY8zTFI4gJZHgZEowjdxjDrbT7zJvmk6igG585my8P6n9jLfEKmC+Hh2VGJthGR
	 z1kcS68kr+sNkktrBmZsuXN82byNyaTfs6KjkRlvdoHWtn8GvctepGygNnQaZ/+Y5Prqo
	 pcUZDf3+mxWqbORv1c1Ikn3qksMkiWKoN0jiwPoAoBkoMaKUpagg8DKPC2XvDVwtLiKVe
	 eOe8LGHZLvSfvpZ8lbQkLzugvQSApGekryqlHo1lO8ecrEbJzHBb5zkntKZ9HvJ8OZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEBkmCPX;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6E1606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 12:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEBkmCPX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so48302525e9.1
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 04:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461170; x=1799065970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=evPj3PjkwdiL3HMrGyc1e7C4lwDYQ8UGpGdKFxKcdcQ=;
        b=aEBkmCPXyYKJROImxvuSr9v3zXfCaZjPUtYJJ9gi5Alj41vZEfaHVG5WYo+kSpIl3+
         0325jbKtfEqqYYswA2MUHa3kt/mm4EA1dzwo5YADfxZRaFM5zdBVpVWe5bd3UeYbpLaH
         N5deD8qMqWGSWkm9oejtEuB7DJzEEQdgXG19dc1Iug4ictyXHRvzb5r8+W8UmkW+xTK1
         v8I+/X2FNNHQ66I3N8wLMRnGYmgIerkmrvKIKZq9MfO3C+kg+035f41jvXmVRrWEeShh
         Zz6/UlsOmywE0xUj/0thk49VoCFg/K5pZAzd789KbG3lC5k4/wfNsU8FbmUEmnDT8S2M
         VW4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461170; x=1799065970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evPj3PjkwdiL3HMrGyc1e7C4lwDYQ8UGpGdKFxKcdcQ=;
        b=1Au3qJleMRVKVYYPAurK4HyebGy43jHxwp8tVcz81PXov+XZxn9B8exqoTH32gADLo
         RTXTo+zO/Gi6x0lDigtq4bqYBuoN1pd38ow/k68To4ta2BEj0WaF77lHJR7ro5Uuxuzf
         5nI+OsuPMdxX+GobDd9Pk0ufM+sueok3kM21/11sUXsgw+ICY5h9+8XqIUEAKo3Kt38z
         /+XcW1Yy325AIXQfuB+T9PfVQulTpwB8qv1lfGSsEc5swtQreVMUyzqxOg+Svppb91Gf
         MAjMQv1ADXEbt9PGtA3QwkI3R7AH2+0K6vMGq/v/XbJlT8Gdz9UqWmkbfFXTGCOknE2X
         PZrg==
X-Forwarded-Encrypted: i=1; AL+hErGXf3ehFKNtyiI/i5xSmCip2Jd9/kxbWZ2gPz2V0U6ign/WHWZ+0CSbYN2Cl7BamB7aEoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv7T9wzrKmLcQmKJGBwmKzLtFQdAtuhkjflPjD6RT3GFr9o7Pq
	Q3Qw+bB/vbt8+Au1EKfZ+oxZZ7DM4gsIzj0OMViW1EEvPGttv7OMjLM8
X-Gm-Gg: AZFdTZfgK0zLeLBMftUju4VQz+QEkwoXAjL3w5ATA198J8MjFrqw9flds1XHWBvgNag
	CQla7SsoeSjJIzVBWJk7X8XS5GkY7v59VtDqAm/MyRDvMVlAq2p/il3U/fyJTBhSATrA+Mf538H
	XUzk1imt5TxkUohodksTkq8xgpiCG8oNlpf24twg9e2NZqm80Bs5jjRcyJF1GiynTA59i+KmudE
	C7Dwko6CeMcNsMoFioqfhZaE+Lp+goZlKTucqCcPcssn/MMj14HSkTvklS7eKaqhtVoVZr3YDP8
	XYWxOXV5ZaegygC2H1NPXQm4CklVkHRZxHasrSB1sOcQKoQfVXCP+1N7ZdvPgfQHXMbSAAwc7qw
	aCwPvrjXEfpn4WTkPQtxPXOBcHlJpPD2Vvnh3jOsrNEjjsoUnyPmKjf2gmLNICRj5oeLWFRxaKI
	zVuHHlucjYWztakjmVf9aUM7mVQOv4vuKKuMgie3cy3T5tnd+TTxQA/D9Fwi7G6bMInVMn9AfLj
	OKP/oX+c0Fa5wUoRkRFGtYaTGxMxbDnZ6GzK1y7uC03ObGZNxl4TvdFVlN6dfryezbrhi2faJoH
	XR0/zC8G3qDXh3kK/acWdOpdF47mACsdsUzwMIQWZAPE0TbKHqr2sX9/s21V1GyR25MM6OOl0Kn
	wvzel22I0htpuOcA=
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdcf8ab589mr298022435e9.11.1798461170263;
        Mon, 28 Dec 2026 04:32:50 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm299542675e9.9.2026.12.28.04.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:32:49 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Peter Maydell <peter.maydell@linaro.org>,
	qemu-arm@nongnu.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Eric Auger <eric.auger@redhat.com>,
	Marc Zyngier <maz@kernel.org>,
	Mohamed Mediouni <mohamed@unpredictable.fr>,
	Khushit Shah <khushit.shah@nutanix.com>,
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	qemu-devel@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v4 0/3] hw/arm/virt: Add a vhe option for nested virtualization
Date: Mon, 28 Dec 2026 17:32:40 +0500
Message-ID: <20261228123243.560011-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Hi,

KVM presents a VHE-only EL2 (HCR_EL2.E2H RES1) to a nested guest unless
KVM_ARM_VCPU_HAS_EL2_E2H0 is requested at vCPU initialization.  Guest
hypervisors which only support nVHE, such as Xen, cannot run in that
mode.  This series adds a tristate vhe option to the virt machine:

  -M virt,virtualization=on,vhe=off -accel kvm -cpu host

Why a dedicated option again
----------------------------

v2 and v3 followed Marc's suggestion and selected the mode through
SYSREG_ID_AA64MMFR1_EL1_VH from Eric's ID register framework.  v4 goes
back to a dedicated option.  This is because:

 - VH does not match what Eric's framework was planning to provide.
   For the host CPU it exposes only KVM-writable ID register fields,
   and VH is not one of them; it is selected at vCPU init.  It needed a
   hardcoded exception, and as Eric pointed out, this blurs the model
   of SYSREG properties being applied at the end of the init chain.
 - Eric's series [4] is not fully merged, so v2/v3 could not be applied
   to master on their own.  v4 is based on current master. This would
   officially make it possible to run Xen on KVM.
 - Other features chosen at vCPU init, such as SVE and pointer
   authentication, already have higher-level options, as Khushit noted.
 - It is a machine option, not a CPU property, because HVF needs the
   EL2 mode before QEMU parses -cpu (Mohamed's timing point).

The direction question on the v3 thread got no reply, so I am posting
the option-based version to move this forward.  If the framework later
supports fields selected at vCPU init, vhe can be mapped onto it.

Behaviour
---------

 - auto (default): unchanged behaviour, the CPU model and accelerator
   default.  It does not detect what the guest needs: with KVM, EL2 is
   VHE-only, so Xen needs an explicit vhe=off.
 - off: nVHE-only EL2.  TCG hides FEAT_VHE from the CPU model, KVM
   requests KVM_ARM_VCPU_HAS_EL2_E2H0 (needs KVM_CAP_ARM_EL2_E2H0).
 - on: requires FEAT_VHE; fails if the CPU model or accelerator does
   not provide it.
 - With HVF, the VH value reported by the host decides: off is accepted
   and on is rejected while HVF only provides nVHE.
 - on/off without virtualization=on is rejected.

With KVM, QEMU checks after vCPU init that the guest sees the requested
ID_AA64MMFR1_EL1.VH value.

Questions
---------

 - Marc objected to a separate property in v1.  Given the reasons above,
   is a dedicated option acceptable?
 - If so, is a machine option fine, or would you prefer a user-visible
   CPU property (-cpu ...,vhe=on|off|auto)?  The CPU side is already a
   separate internal "x-vhe" property, so either is easy to provide.

Changes since v3 [3]:

 - Dropped the dependency on Eric's framework and the
   SYSREG_ID_AA64MMFR1_EL1_VH exception; returned to a vhe option.
 - Made the option a tristate, default auto (Mohamed's v1 comment).
 - HVF: vhe=off is accepted and vhe=on is checked against the host ID
   registers, instead of the misleading "does not support disabling
   VHE" error from v1 (Mohamed).
 - Dropped the explicit ID register refresh (Khushit, Eric); QEMU now
   only checks the guest-visible VH after vCPU init.
 - vhe=on/off without virtualization=on is rejected instead of ignored.
 - Split into three patches: CPU and KVM support, virt option, tests.
 - Existing functional tests are unchanged; new vhe=off tests for TCG
   and KVM check that the guest hypervisor initializes in nVHE mode.

Testing
-------

AmpereOne A192-32X, host kernel 6.18.29-arm64, QEMU master 90f510207ed9:

 - Builds: TCG-only, KVM-only, TCG+KVM, aarch64-linux-user; each patch
   also builds TCG-only and KVM-only
 - All 37 qtest-aarch64 tests pass
 - test_kvm.py: KVM-only build 4 pass; TCG-only build 3 pass, 1 skip
   (the KVM test)
 - Guest boots:

     guest                       off          on         auto
     KVM Linux 6.12.67           nVHE         VHE        VHE
     KVM QNX Hypervisor 8.0      nVHE         VHE        VHE
     KVM Xen 4.23-unstable       dom0 login   no output  no output
     TCG Linux 6.12.67           nVHE         VHE        VHE
     TCG QNX Hypervisor 8.0      nVHE         VHE        VHE
     TCG Xen 4.23-unstable       dom0 login   dom0 login dom0 login

   All Linux and QNX boots reach login.  "no output" is no console
   output within 45s.
 - Rejected: vhe=on with TCG cortex-a72; vhe=off with TCG cortex-a15;
   vhe=on/off without virtualization=on (TCG, KVM)
 - TCG migration to and from a file completes with off, on and auto.
   KVM migration is already blocked by QEMU for nested virtualization.

Not tested: HVF.

[1] v1: https://lore.kernel.org/qemu-devel/20261121095636.289814-1-haseebashraf091@gmail.com/
[2] v2: https://lore.kernel.org/qemu-devel/20261121204601.741616-1-haseebashraf091@gmail.com/
[3] v3: https://lore.kernel.org/qemu-devel/20261126052741.90607-1-haseebashraf091@gmail.com/
[4] Eric's ID register series: https://patchew.org/QEMU/20261030131406.461599-1-eric.auger@redhat.com/

Thanks,
Haseeb

Haseeb Ashraf (3):
  target/arm: Let boards select a VHE or nVHE-only EL2
  hw/arm/virt: Add a vhe option
  tests/functional: Add nVHE-only EL2 tests for aarch64 virt

 docs/system/arm/virt.rst             | 21 +++++++++++++
 hw/arm/virt.c                        | 44 ++++++++++++++++++++++++++++
 include/hw/arm/virt.h                |  1 +
 target/arm/cpu.c                     | 41 ++++++++++++++++++++++++++
 target/arm/cpu.h                     |  5 ++++
 target/arm/kvm-stub.c                |  5 ++++
 target/arm/kvm.c                     | 32 ++++++++++++++++++++
 target/arm/kvm_arm.h                 | 13 ++++++++
 tests/functional/aarch64/test_kvm.py | 30 +++++++++++++++++--
 9 files changed, 190 insertions(+), 2 deletions(-)


base-commit: 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093
-- 
2.47.3

