Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543480;
	b=1OvycMqs4EJ7XmmDZXtoTpOjeOfHoRdE/psiclBwOfNYXdMedEV9ZTeVZ3zzIXXAYgqZ
	 WAXPzLwTm2cKqZhh4+ZhOQLswSgNonUg6Qr+TguxwLI8HlGLv+N4aHKxbFmg6UTS0g8Kv
	 qHRMFAfTAM84cS2hosr0gOhe/aIvZFbxWLs8N6obeJYwWQ7C7i0pLXJoLi00dubc9k+J4
	 bd996KE2lT0PFruuosYHbPdsyQB0vuGc7W3gOhZtQbL37Q+f/1lIkSfdPt/LxVJCO1+8K
	 ymC+WeZDNO+L5IEsCwwFJWgbsQgbHpC3i91HMPAUWVk428MrTGn1ONm+jtI4pilRxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7v+mvtw7sgz+IJWlQXB8LNZwB+CzmnmW108BLvbr2BI=;
	b=jo+Z0jfVG84X4xDv7NMjg6VqKycj8cJwnxhvN713hobA+tNMujy1gCdlxO39n3YNl+SQ
	 dCKWG4XWahT72R87HYhO6qnUAhw3Qp9+Z865Aalyr7h4I0SlQVdKqcfj1jiOf3prPaiy5
	 koaSxM8UwLkpF1HrBLd9buX+zI9fWkp8dP24RdmWy8iPUCKPhy/pg1bF0STpD2VDkHNKK
	 zwfbDGAtO1Kpzf3XBp/ZSyI/yTJv9oeG1/8nZbVrd/0hx/OqvUfGRmTbSf+C5eXsf4vYt
	 bM7nvkKO2AWwP5qF9HKm2SdU3SLqd+27R4QdxI+5g/3pTN7zCPwVnHF4Cc+SupMGiQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Par2Ifoz;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69731606A323
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69731606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Par2Ifoz
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b271e573adso581314b3a.2
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543480; x=1798148280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7v+mvtw7sgz+IJWlQXB8LNZwB+CzmnmW108BLvbr2BI=;
        b=Par2IfozbI7SEds82rVLe/Yr3doVFtTxwF/MWKaPHGbig0pbYSyYEdVTrf6USyF5Ag
         +Ow5UD9+Z9S8Ec1VU2XUWZy8wds/LX/HnejFKicEJnHhNy6V4fkNei9HBLjJVkhZwhIG
         qzxRJ8g1L8Bs0T9aI8LVFgQGdZuCMlcFf2SLlpN91ufOpvJgC72Jf5022/mR9pFctDc7
         A+d7Vvt3pmXeqCtbIsz6WprdH+Vgo/s+ymVDEjmH7Jl9ozDYvpnz3FQxFftbUrKTVkBA
         RH5DGmT0CwpZy79vtlZGK92+F3FgaCqDiXrBkzLXjUpszIggaRjymlTkLqLCjTM4X0iP
         4O3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543480; x=1798148280;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7v+mvtw7sgz+IJWlQXB8LNZwB+CzmnmW108BLvbr2BI=;
        b=CmTwc4ObTVKNp90/8cJ1LCiDUaPmjNiE7PmMrqQkJbkTVWyKb9q1SZpa8/LPhrUXTB
         Vcw1nnpVTv9A0IzdEsSoWkzACNZbF6+/G9ivmyFlGgLsltgIBmaFMFBmyIF15tTt2x6g
         GM8y0K21qm0ExOJehDweHuJ4IkZVdcpzMCxOZhekAfaYYWXf/ZSdpA/qfkj1DxdP9lP9
         2b+8+DBX2yT5nbMQTE7w5DQVSxpVLLYAnOg18EoInytDbSk413zm4dP2f9HitUhI18vF
         5kYbR8R8WkhYwPeJJ85M14uLY8ZN2EoTaF+QLIFowqiJ5If1KKQ6MZ26PX+ZkYWjleVU
         ulCA==
X-Forwarded-Encrypted: i=1; AL+hErHkG4IL8cEHG0aDn29Wkw/AASDCWDnxCCo7ta+BqdJ8s4cDb0KDJa6QCFGhqa9AcXCvaWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiMmjvvpUxK5BrH1UNyU2Xw1ewTqJtPj2FvYPWOeEwChwXlWh5
	DPdZWSPVjhZ5ylF1DzHit0jNvB/7RV5K7nv3bDkM6qjknE8Cr73ra42qkHglAE/yf6Q=
X-Gm-Gg: AZFdTZcG0rEmcJYOXwrLRCKUP6jfBOH2/9e+N618z8j6zxlDX7dKcN/0Y0OA2wY6I6E
	YZR/KFkIij++cDhCsVEXAXswrwQ+DHYr/dWtDb5alYQ17x0u+bZLNFG6Cn7wK74W/93osx6tTU2
	X2y1wE+jXMLK+fKVx7RfshqA8W92YfeROVwrbwpk0MgdFtu/BFNAHNBts/0Y5AiLu1qG/j/a+aQ
	9KtkIdcHH+snYIasJY0+eFe0jDrKs7nDtTJ5NcPiuQ3Eg3v6tA9xpwLNPglVQ4Ub3cnw18sldNG
	FOy9jR1V+p5t30fGZ2xkgOB/5+7fMIMgk0R/ufptQAQMljGqN7Ig7oG+mwqxfl9vtMjLQb403qb
	+JWXjgKIUFSkyscenFt9Gn9GAbuIvtDSoNsKKXh3R6CRNT/weURBPJ2vAwlfro6xtyS3kDk/JrT
	j/oLxn6yhzuBC9QEPqM0A1MKwPN/zlRmPfXfbNb294+PnwEqnIA47HQN8LwPdikAxNL6umDT+lF
	7Rcv3KOvvXv0U7wHINJWGwhM7olM8ExEGBZvLUESh+9GE2maD5EXDDm0bqTM4+ve+NQP4aZ0gqD
	BB8yJm/HPDtAY/ySuToFesd/UL72hPFMmjT6UItjigwWqNZaFCvqXKOEv3SytGnM4kT1awSYqq7
	1
X-Received: by 2002:a17:90b:224c:b0:3b5:728d:2d30 with SMTP id 98e67ed59e1d1-3b970299905mr2470280a91.40.1797543479570;
        Thu, 17 Dec 2026 13:37:59 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:37:59 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com,
	kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	peter.maydell@linaro.org,
	mst@redhat.com,
	cohuck@redhat.com,
	pbonzini@redhat.com,
	eblake@redhat.com,
	armbru@redhat.com,
	enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org,
	gshan@redhat.com,
	michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 00/24] Add Realm support to QEMU-VMM 
Date: Thu, 17 Dec 2026 15:37:33 -0600
Message-ID: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patchset provides minimal functionality to start a Realm VM
from an Arm RME capable host using the following command line:

qemu-system-aarch64 \
 -M confidential-guest-support=rme0,memory-backend=ram0 \
 -object rme-guest,id=rme0 \
 -object memory-backend-memfd,id=ram0,size=1G,share=on \
 -cpu host -M virt -enable-kvm -M gic-version=3,its=on -nodefaults ..

It is a refactoring of Jean-Philippe Brucker's initial work dating from a while
back.  It is based on Steven Price's latest work [1] and the integration branch
that comes with it.  It is also compatible with Michael Roth's third revision of
his work on guest-memfd convert-in-place [2], rebased to QEMU master.

It was tested on the QEMU SBSA machine.

For convenience a repository is hosted here [3], along with the TF-A [4],
RMM [5] and kernel [6].  Instructions to compile and run the entire stack are
here [7].

Of all the issues raised by Gavin in this post [8], only the last one, i.e (5),
has yet to be addressed.  The other ones have either been fixed or commented on.

[1]. https://lore.kernel.org/kvm/20261216161749.161009-1-steven.price@arm.com/ 
[2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@amd.com/
[3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v8?ref_type=heads
[4]. https://gitlab.com/Linaro/cca-public/tf-a/trusted-firmware-a/-/tree/cca/v13?ref_type=heads
[5]. https://gitlab.com/Linaro/cca-public/rmm/-/tree/cca/v20?ref_type=heads
[6]. https://gitlab.com/Linaro/cca-public/linux/-/tree/upstream-v7?ref_type=heads
[7]. https://gitlab.com/Linaro/cca-public/build-instructions
[8]. https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/T/#ma596f1f403f045262a39cbddd796349eb7d02e63

v7: https://lore.kernel.org/kvm/20261209201627.358877-1-mathieu.poirier@linaro.org/
v6: https://lore.kernel.org/kvm/20261109223110.1619504-1-mathieu.poirier@linaro.org/
v5: https://lore.kernel.org/kvm/20261002202026.1204110-1-mathieu.poirier@linaro.org/
v4: https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/
v3: https://lore.kernel.org/kvm/20260825220101.3443954-1-mathieu.poirier@linaro.org/
v2: https://lore.kernel.org/kvm/20260728192630.240375-1-mathieu.poirier@linaro.org/
v1: https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg02307.html

Changes for V8:
- Added a missing `return` statement to patch 14/24 (Kohei)
- Fix compilation failure when CONFIG_USER_ONLY is set in 13/24 (Markus) 

Jean-Philippe Brucker (20):
  [NOT-FOR-MERGE] linux-headers: Add RME related definitions
  target/arm: Add confidential guest support
  target/arm/kvm: Split kvm_arch_get/put_registers
  target/arm/kvm-rme: Initialize vCPU
  target/arm/kvm: Create scratch Realm VM when requested
  target/arm/kvm: Use kvm_vm_check_extension() where necessary
  target/arm/kvm-rme: Keep track of images loaded in Realm memory
  target/arm/cpu: Set number of breakpoints and watchpoints in KVM
  target/arm/cpu: Set number of PMU counters in KVM
  target/arm/cpu: Don't read Realm registers
  hw/arm/virt: Set proper conduit method for Realms
  hw/arm/virt: Embed Realm VM type with IPA address space
  hw/arm/virt: Reserve one bit of guest physical address for RME
  hw/arm/virt: Disable DTB randomness for confidential VMs
  hw/arm/virt: Move virt_flash_create() to machvirt_init()
  hw/arm/virt: Use RAM instead of flash for confidential guest firmware
  target/arm/kvm-rme: Add DMA remapping for the shared memory region
  docs/interop/firmware.json: Add arm-rme firmware feature
  hw/arm/boot: Load DTB as is for confidential VMs
  hw/arm/boot: Skip bootloader for confidential guests

Lorenzo Pieralisi (1):
  target/arm/kvm: Add support for PSCI 0.2 to 'features' flag

Mathieu Poirier (3):
  target/arm/kvm-rme: Add mechanic to initialize realms
  target/arm/kvm-rme: Populate Realm with runtime images
  target/arm/cpu: Don't adjust virtual counter for Realms

 docs/interop/firmware.json                 |   5 +-
 docs/system/arm/virt.rst                   |   9 +-
 docs/system/confidential-guest-support.rst |   1 +
 hw/arm/boot.c                              |  70 +++-
 hw/arm/virt.c                              | 142 ++++++--
 hw/core/loader.c                           |  24 ++
 include/hw/arm/boot.h                      |   9 +
 include/hw/arm/virt.h                      |   2 +-
 include/hw/core/loader.h                   |  14 +
 linux-headers/linux/kvm.h                  |  18 +-
 qapi/qom.json                              |   1 +
 target/arm/arm-qmp-cmds.c                  |   1 +
 target/arm/cpu.c                           |   7 +
 target/arm/cpu.h                           |   7 +
 target/arm/cpu64.c                         | 135 +++++++
 target/arm/kvm-rme.c                       | 395 +++++++++++++++++++++
 target/arm/kvm-stub.c                      |   4 +
 target/arm/kvm.c                           | 223 +++++++++++-
 target/arm/kvm_arm.h                       |  10 +
 target/arm/meson.build                     |   5 +-
 20 files changed, 1030 insertions(+), 52 deletions(-)
 create mode 100644 target/arm/kvm-rme.c

-- 
2.53.0

