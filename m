Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592889;
	b=hlGMxbWw0mRfogsixiHdGEV7uKqCn8MQ7oFArf0mG3UZaBN8rpA/kvepLYHmbJCtttl3
	 DOeIRdEVyFBVF+hexl6ewtyQVv8s32xCg35i0yGEo9Kr/U88Op6e7iXoXYNcR4Q+kfAwK
	 6u/i7o3mFxhUyfykKCRxlhZo0DgxfFzZkalHVYNarx1L1+8/tnjHQp6QbEsQSG20xFncY
	 pkd/ThrgjT5gtuzYuToLOnRx6/o1DSIND5ev2QiRT2YbNLmwT+dzOcE6RMbgD6YiOHIV9
	 0FsckDWgMzJ8uXYRAID/TlnRE/AVJqXCs/xsmTDIKwDoSlYXMaimwGJkMU2+YGuuxUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
	b=bTAWA5k4WJ6FW+MWEUYsE/4W/paFKisHrDAIvvYFlahKfB0jRoqb38N3ppzCUqblqTDP
	 6BjfVUEKa7KqQln4peSsTc+SalkPeJjmJnWgEDHf12sQ6It3zlcMYpY2BtSolphJJDGiO
	 VRK6dOeVhMhQIinnTAIX2NJ73AXrhrl7v4sAj6r0SPEV2TEWkXGcTi3k3brHGwQtz+91r
	 UOBt7VARazcov/iOmabEBfEghwm2aBPehL8SMRU7JDGb5MCqtfHbQRVpjGq7+GCmurzY0
	 98Z4Ze1mTkNKv86EHRlF8ktUUS7w1VfhAg3VSWrfsupRxCz6zNTL6osLo+jVoylV2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GUwtPm1o;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606F0606A32F
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GUwtPm1o
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1433594f8f.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 03:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592887; x=1798197687; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
        b=GUwtPm1oo2wRFXFGg1PuuVPdsz/rvgTHJswxXeUz2xA0XSUG1WQYzxayQpRoWFRa9T
         pkm2JqVzh+KDkF5TtPIH0NysCsZMk/xgep2W3qDSfKRV9yT2FC6Musj+Bg820o7L+QOY
         uxHXxu0oOZMV3I3pS1ku7AHex155LJ3oe7hhXBDcjFROJ1hAHuH9OlWRsAAU7J2iSB/Y
         GA2NWI+4lot0fQQfL3aEhJHxKpG5JQUQg9iLyS2J5BsAf9TjduBPOU6jdyYphGPQMokc
         ifADNiqjb4NLDSpC+ChpDQbh1B9CS1rbY61+DRk1hP+CaMYDcjwJRq4KwqkPMTjejnRz
         Lweg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592887; x=1798197687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
        b=EWdmEebruKihvWmUPFcOD8o+Zo5N5tVTpvkVkKKpVgaQXTDLrcF/v8sfqJiFNCsrr5
         FJR4dBvDv89R/uhqbZTwjl51owygFZngnDuRgEXaJqhyUabK19iP9JO4Z87VrySMBx5j
         2yKvla74GHBXF42XV4VkQgM+5N2DCcuXokJu3T1kvZK8r9tM2ZkGAc5HzoTHXsr0WiPJ
         tenFZcYnwBSOkzufq6YS4p31NvPwa1RgNJRdMI0TTdStiWvMWAT7rGMmEaw/hg5eEoRI
         /6XYvarx23CDD6PaEWLVCwV+wWOPkkXlWE7sUCj1Uuc/H4yFfZa9eR60OCzefF90MpNq
         iCFw==
X-Forwarded-Encrypted: i=1; AL+hErGb1o277sd4+8b44zfyMyXuaOeQF3CdjybzIgqbmaJYts+Yk+YZQpnpeivv+A8U27g4gvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxQgajOrKwftEnHfDYYB6TnUWj7Re8b1Kg4Sb0zIgmIBzY02/L
	ARCE/E+DbtgqZPS7VqpFkMB+G7illXBZBRBJwrBuxV4Fzb32d3bxYqb+GMBgmL8wLzo=
X-Gm-Gg: AZFdTZdWbGNDjOmVgJqUmyWufsVP6KBTN/xiZQOjV8Gqj9IAZxWAoeIVYErR5WNTTwL
	sGLYEtFkeTCIyhDdXkCyKWsfbOWPrbB3C55sLU9w154dDDCP/hWoJsUVXkaQeL7ROk8DN6k/BWd
	oWUfNTsNxkQm9KirxELTXHdV0q+8yQPsjkVrpByAlEDje4o/8Cebc+Rzpn/01s7iiSoBkHqKhAV
	/9KSUpsFMNsTYu/Jkqw6l+Qx0+OqKKV6Jhkz38SVbm2P5E/5tP/XyMvJJ8FUsNTxckKOsptSp8v
	6qZCEvx4BUGCx2JX9MJdZFiq6O0uhbGYJpv56svtKhcfRsUHljPMa+404T/H8MK2peclpbYb0Db
	8+H/KmQHi5XVvoRKIAOHpPNMxvLINNGRmNM/4TBiMxVkJZEP7x0AJIWUzhg7CFruFr4oK+0uef5
	bYuZMO/IIsJGzQj0Wr9+5BwzF/0mZ5xVshaM67l6PQ9Wa+BB8dIkL6dTVybFd2Ke1UDppWLZTqO
	injOs4xcl46zDa/vd0YR+0KpwPUuWeiR5tffgnz9WGnY+iJWU/3X8yqe0fmL4RJ5xJT9txUanKM
	u+7qYk2Ec3+dyqmchuGn67RqmEhkfbnHuPqdfBU8ZydGisJDUot7/Z4xCLTG1EA=
X-Received: by 2002:adf:e010:0:20b0:4e3:326d:105f with SMTP id ffacd0b85a97d-4ec1e51c046mr6873254f8f.24.1797592886606;
        Fri, 18 Dec 2026 03:21:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm19054371f8f.32.2026.12.18.03.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Date: Fri, 18 Dec 2026 14:21:02 +0300
Message-Id: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02MPQrDMAxGrxI0V2AZE0qvUjpYjpqogxusJBRC7
 l47XTq+7+ftYFJUDG7dDkU2NX3nCnTpIE0xj4I6VAbvfE+erriNmtBkWWcM5KjnwNEFgnqYizz
 1c8rujx/byi9JSzO0BUcT5BJzmlr052oNHMcX94TZjZAAAAA=
X-Change-ID: 20261218-vgic-setup-41016b4ba041
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are minor bugs that affect vgic initialization.  They come
from our formal analysis at Pereq.  I don't think any of them have any
effect on real life, but they're hopefully easy to review.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      KVM: arm64: vgic-its: Reset ->vgic_its_base on error path
      KVM: arm64: vgic: Don't lower max_vcpus when kvm_vgic_create() fails
      KVM: arm64: vgic-v3: Reject REDIST_REGION after a legacy REDIST address
      KVM: arm64: selftests: Update the mixed REDIST_REGION and REDIST test
      KVM: arm64: vgic-v5: Read the VM id after the init check when saving ISTs

 arch/arm64/kvm/vgic/vgic-init.c               | 13 ++++++++-----
 arch/arm64/kvm/vgic/vgic-its.c                |  2 ++
 arch/arm64/kvm/vgic/vgic-mmio-v3.c            |  2 +-
 arch/arm64/kvm/vgic/vgic-v5.c                 |  4 +++-
 tools/testing/selftests/kvm/arm64/vgic_init.c |  6 ++++++
 5 files changed, 20 insertions(+), 7 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-vgic-setup-41016b4ba041

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

