Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847391;
	b=rV/NNym3GyVFkTlxcso8ZzKHb2BA9lmOZDCroy2AYNI4Jpa2bcigqkrxt+QWixXBukd3
	 u5cCXVUSPxtKomKlgmA3sSKz5DPuY2hjTkuxd/AwlTLf4VlUjtpfnjpcrl6BW/Xa2qn6a
	 FsAG0xk4QjeBm6sGjdy0iu5tSZvUrY9U4x3FFQuHiaDgJqB5KKJ8RGhVgY4rGYkgfC+jh
	 LL8WE3nWnoLcfUTJKbalHi6KSwJmo3AL7qBBRsrMtKOgyEmtwuIKZbiSYTFafB2gVp24a
	 DzeXRxEud/RbKjZKbHEkJqSFM1U+W/0BBCEyYHIpUnzcKfO94tAAnrU07IeaQihu3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L3WpY6pPPdLHN1lwuiXEt54qpt4myQUqiOH0lHnBY/Q=;
	b=ChSQ6JKwadSOaORLe0fAITuhAKpoBZSq8QMRBS41gX62YrA5a5xNiUtlD0SllKYhkfN1
	 dcnJuMJylC8pMq9jtD6DnPy7xw6flQ2KgMJDl50bAjJo3fKuZ5W95gIkU3/0V2z8ZPE3I
	 DoQMiyNJ/OSNj49VeiRjGa/tQMYMsVYF0Vf+jbF3wjT6514ZL4TE0byesnIgRraC30KaK
	 KG94UmblhDj3D72jfEDP4LfahKqw0toWGzdWi0tx2LQdj0gErsCdHUr3vCXfZkQrW41T7
	 co3eusMI7pHXHq6xDIsifFlEzD2fBaJq45PwHXbA8fIqOHFUX7DMn58pHbHTj5dmD3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CfX15Eco;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8248606A31A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8248606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CfX15Eco
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f045b921caso9041205ad.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847390; x=1797452190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3WpY6pPPdLHN1lwuiXEt54qpt4myQUqiOH0lHnBY/Q=;
        b=CfX15EcoTYWiDOhHNoPmk9ciaPbNXsEXVF3zfIfqD6kCIyCH+MjNXVDY4+XM4WCemC
         dYQ6ot/Z2MgOwPV6UBD15dTagkexMO98CHU10dy7HdNo7tmQ7tTj7H1zX/5ZSEwM/Hnb
         blDzV951Doa+o3yyMVqkPTq5YXI+xgcvnRiBG0tRDK/as2XkVxLTi6tpcURjXJr/nHYP
         iqY3pmIK+KdrTi4GoIi0bmwcnPHjVZNM7EjwUhZRCR5US7t3dcnvzPlrDgcST6464zrs
         0Bher4ydGHoywnOsrhBKKqPDk7FZV+8+A+x3ccDoje6pON5wJbaEQaJ7x6hrbGuQBg1+
         HgHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847390; x=1797452190;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L3WpY6pPPdLHN1lwuiXEt54qpt4myQUqiOH0lHnBY/Q=;
        b=wHMTblC559QPCcfyKwTZVKK/cOAsXDSVl6rL8a2aLSnvjnGLmrO3OSw4vQlTScZIN4
         CbI1RQ4gX+S1pgJk21o+dqBeqzD0NmtWSKyRBcW9UR2PNarHjiL65LukLRSbVZgE5s4j
         /d4t2bi4dP2oDhuoUOWBURFk5xhQ89dtVrE+nkajJHRbTjQ3zhBvINj0eHTujeNn8HjI
         OB/SNgjRbKkiGyrQRPA5kk34VZRSlK0yj9k36DD4XODrJqLud45hWUlawEx4ucllVHL1
         rSV+sO4tQpq8CDqXQIHLTF6z5vmL+WwqoJs++Gzq8BRsYbuIE+eQxcElySi6soE7H934
         HPrw==
X-Forwarded-Encrypted: i=1; AL+hErEvW3uDsrIOUu2fxSQ3wOQERCrbRRZPDh8O+j6o44mhgMCoHHRPGDNCFzua4i0E1MZKQ2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEpgGkx/roXEfw978ivdBkoPtlzeuxtKzqG93Ab1+7GlbO7oRi
	Va0fFSK0pmINO5uw5yi5li3crwmGmVcdv594D3OwcIbf5rXbyQB9kkFnD6V5wwP+UzA=
X-Gm-Gg: AZFdTZcljsvCKZAaQMjZsvPtDcYZzeJODk4TFtR0kOHpwdYJcTWN5AFsmdopYTPFFSn
	QIvwdXTXgIkpZ+6E5uop72TKoEEnnpdAvOthmSqc2+gynZ9GEzknQ8Kn+xs0PsejtGsGmLpEzQj
	vkiUDzzaHAiR/kXX9jNMaFkFd4UIVporSEh7e9oARPUzSfvP9n7DZDDnO/UkpbKgNLm5KuA3gcr
	rbdMho93sbuxxlbwa39mE6E8jVDmdRCZ7cZeYbORuoS+KOtz3gnGE5U4RpblvNgqoEpb104qgBp
	nrBI56myMfR3tHGblFXZdK0dQjf00EAwJVF3LPilvSrLzKrUoEn0Lm/iNDiL5gt7ls0ZQB684WK
	1A9vQdXpyv2swXUFCG17A8J2wagPLpVrX4TtbnJKMjSgVlAguKjGF3fm1fwSsZ12sD02NLDtXjx
	m3u0IJe8w5uPWqwYgwNpjfq7G5W8B2qFgH87oKFReXvl5O67mYI7ZimMcXM9Ts7cU0DmacJZjE3
	M3prXADCD2GvO2YFvRP6K8XPjUgau9SBlHTrMzCDONuW1gZySUFh+PHhat7f/qd1i/727521Iix
	q8Mi6oZZW8tZY91d465EzJ7e0tgVIuyAuz/yKbiCqnQ0o+yi8Gm7weQ=
X-Received: by 2002:a17:902:fc43:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f42c559133mr40992725ad.9.1796847389861;
        Wed, 09 Dec 2026 12:16:29 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:29 -0800 (PST)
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
Subject: [PATCH v7 00/24] Add Realm support to QEMU-VMM
Date: Wed,  9 Dec 2026 14:16:03 -0600
Message-ID: <20261209201627.358877-1-mathieu.poirier@linaro.org>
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

[1]. https://lore.kernel.org/kvm/axLnQQFSSNMOM03U@FCCLS0092175.localdomain/T/#m5d3adf264c838d59a8a90750be171ffda90635db  
[2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@amd.com/
[3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v7?ref_type=heads 
[4]. https://gitlab.com/Linaro/cca-public/tf-a/trusted-firmware-a/-/tree/cca/v13?ref_type=heads
[5]. https://gitlab.com/Linaro/cca-public/rmm/-/tree/cca/v20?ref_type=heads
[6]. https://gitlab.com/Linaro/cca-public/linux/-/tree/upstream-v7?ref_type=heads 
[7]. https://gitlab.com/Linaro/cca-public/build-instructions 
[8]. https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/T/#ma596f1f403f045262a39cbddd796349eb7d02e63


RFC v6: https://lore.kernel.org/kvm/20261109223110.1619504-1-mathieu.poirier@linaro.org/
RFC v5: https://lore.kernel.org/kvm/20261002202026.1204110-1-mathieu.poirier@linaro.org/
RFC v4: https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/
RFC v3: https://lore.kernel.org/kvm/20260825220101.3443954-1-mathieu.poirier@linaro.org/
RFC v2: https://lore.kernel.org/kvm/20260728192630.240375-1-mathieu.poirier@linaro.org/
RFC v1: https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg02307.html

Changes for V7:
- Patch [14/24] is new, preventing the VMM from setting the virtual counter
  register. 
 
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
 target/arm/cpu.c                           |   5 +
 target/arm/cpu.h                           |   7 +
 target/arm/cpu64.c                         | 135 +++++++
 target/arm/kvm-rme.c                       | 395 +++++++++++++++++++++
 target/arm/kvm-stub.c                      |   4 +
 target/arm/kvm.c                           | 222 +++++++++++-
 target/arm/kvm_arm.h                       |  10 +
 target/arm/meson.build                     |   5 +-
 20 files changed, 1027 insertions(+), 52 deletions(-)
 create mode 100644 target/arm/kvm-rme.c

-- 
2.53.0

