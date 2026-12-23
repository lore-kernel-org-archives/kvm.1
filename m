Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022688;
	b=lBUOTGdBOunKnfhwr4eyxr5bg//CXbVI7WH2V8OBN5goYD5Vqfu42UBftMm7LmvweeY2
	 Nrxx4/Y/fyJPb1vAsT/9WCLkMQaKIaz2LZ3GsZYqrN6aH5yXDhPSEJSrdVNgwUaKiCVJz
	 VEOUgGXiz1Aqvhc8KJ845M2J5JrcFJvr5tHOH0PDU17ejUPc/Z/2oMcQorJD+6DBpwVNB
	 QOfFUHljSsjU5HKlRfH2jRHWdR8eQckjFbgLpSQjeXtYr0H1AdjQorypD31eIG9BXt/Wl
	 4DJyWBvzcNIvi/mx/Y+55kxZVYx6AjNfjSKhMnKjSPOZViDj07+Js94pHDLYOVs71Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mN0py+61+ZGjgyVDjXni5fcqSoq3BlUeUr/IfPTE4NM=;
	b=b6g5MzXgPONr7ER1Ts1Y8DCKeiEySrGEekglByxoazJCKMOaRh7HvokxUBEFhPjyhXxq
	 /OOEFZ96IQG56O7pCggpXariAUjShIKqQcYtBb5dj7WVoNHrHQQUfHSBuO5jz+KJJt7Dr
	 eAO6zOX+AYqajQFYxAOTo6IkdaorxphmWDGwoKY6XjVsgmCLSDRE1HdvCMzNnZyWlv9nK
	 sPpM4A8ayLAa8u1qFSw10AAUkxzMWwo+HOMZbDuibqoy/u5+xCz0ZprXC2SNGjMTyaqyM
	 0ztiLDXiSNihmHACK7AU+GR8FBZc5aAhGu0sfwsmmD8RgEh0IMdKlUJvrAlmADTmNEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdCioHoC;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A09606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 10:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A09606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdCioHoC
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f402a5e13bso11298565ad.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 02:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022687; x=1798627487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mN0py+61+ZGjgyVDjXni5fcqSoq3BlUeUr/IfPTE4NM=;
        b=tdCioHoCQAwzKmfYeh4x0K23q/M2oEDfadcW3mncGRmRKr2pmP2akdVt1u+0F3YX70
         J6GKfGBfCIHcYaGgOlSzuygv+I3XEcEPLtnMRdycdvzCHq+Iuuf2J7IY6m+bT1qkkrfO
         ejW3L+YSwyRLZ6ght7BgFbh5MSOOsJdsI11xcKVzHK/kPrvGrKrJYGnU4b5bATzzjSMs
         Gkb7TJrt5M41bMPTj1nI2vJLi8n7KeeJZwmFwl4oOrRLjCMl0jOyRKDxdREQDXi3/hFv
         IdheWwc6OSzOkIQe5pmy4yRKx2RA85UqDbR6knykqDndYPHAuGwbdzcd7ESok7Oanuo9
         z4ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022687; x=1798627487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mN0py+61+ZGjgyVDjXni5fcqSoq3BlUeUr/IfPTE4NM=;
        b=GjzYeONHRVQMaYQ3Dftusyh7LJasAd5lmPv3fyaYE2t50sz8Mdmom7SmMWsrambCgr
         u5hXIIn0YfLk/FUzHyS/FIRRtW+Lc/xmKSjHPaE05DE5FaYwwb/IjYhnVhx9BHM5kRoH
         26rhwWGYewhf4/LjNiOfbN0yNogZZFqEgxbDQHHVHZi9NsbZMRnmin+kKmmtJSH7w+2P
         Stn1tWrOkf0XeDMWQNx9zwn9i6VXxRPcuMFgpq+BfRbksW1fSCWMONcAV8S7b/nnXsrd
         yckyyqhf/WlPF7lYMh0DbUtnlXf6opCcHII6qvprtII33gsDC/KLxoU93n7WIBRi6er4
         HyjA==
X-Forwarded-Encrypted: i=1; AL+hErFx7c4yH8R7iS9QU5RsOdp2r+5OvILpFohmV9vnR0W3erEtI3Huir2a+P0cuCi9DD9vFbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN6jFzoBnSNucoAhxGU+V6UMxUPAVyL27xnWdawIxnXRlmAKcn
	/3KhUF/gnB6ckNz24W6q+QLm5I0Rqpz1KYyicjDFY8XO/jXUg90mRwlK
X-Gm-Gg: AZFdTZdeQm5mOuU/cjpfyO8pezAy6cN5QCuGCzRFU8021GYhk28albN6TkT6fk5iZhe
	udPI7Or8TU+9qNl/lNnm9e8yAa4rnLLCGGMUjh1jXV5ia2M2KhSvQEQaMdNkGyJ+73vHY1j0Pgc
	NqTnDO+6cRzU6BunGFrsX5KnYT5G9coqwg69b9ftgekp9qp/CV4Mt4mlGERtlVrRm6pVvBSupX/
	i1sRz1f2s+w5XeU75LJ+jmc5f0ktCJGhXCkblg4Lv/QeRrxQRJLWSzP3fTPdcczU8EhXx6MgOVT
	hkhRJvUedbzIq5s7Fk3V3y48XsDBHfrV3iHRMawwWsgmNcRjP7EtIy90lg6E1KXq/UbboZgzCYW
	5WUw7IfLknUQEFU3RXnSiqvKYo9AJtfeglB/kl4ybI+K5X00OjM960AHu7Anp15d1+K5mAIMmRT
	I4wIwX2Yri+/8R7vo3zkFlYQtMOLKXuDNrTnfgQCx+nyqyCIz+Bmpr5bdMJ70gKRfZMTDdYDw+E
	6SS73MeVkLAufXvx09Ovq7W86/C1n2MoQRnxhKKJDutfwIJpqrW011u4x8VSp0KA32Y/6AQvHH/
	+gsV3DHN2s45SSqesWmiyQS5Ce3tlZHShX0wCHz7X4u2MQ+I3I57LQXANzOW8JOWKrGorbltyOE
	HF9jbtK60lniI
X-Received: by 2002:a17:902:e804:b0:2f7:6f9b:7533 with SMTP id d9443c01a7336-2f77210e8e1mr46077555ad.12.1798022687126;
        Wed, 23 Dec 2026 02:44:47 -0800 (PST)
Received: from LIKEXU-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm36740135ad.18.2026.12.23.02.44.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:44:46 -0800 (PST)
From: Like Xu <like.xu.linux@gmail.com>
X-Google-Original-From: Like Xu <likexu@tencent.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org
Subject: [PATCH 0/2] KVM: arm64: Fix NV ID register handling and selftests
Date: Wed, 23 Dec 2026 18:44:40 +0800
Message-ID: <20261223104442.76038-1-likexu@tencent.com>
X-Mailer: git-send-email 2.54.0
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

This series fixes two ID register selftest failures observed when
running KVM/arm64 selftests with nested virtualization (NV) enabled:

  not ok 12 selftests: kvm: aarch32_id_regs # exit=254
  not ok 26 selftests: kvm: set_id_regs # exit=254

Like Xu (2):
  KVM: arm64: Hide AArch32 ID regs for NV guests
  KVM: arm64: selftests: Accept NV DoubleLock compatibility writes

 arch/arm64/kvm/sys_regs.c                     | 12 ++++++++---
 arch/arm64/kvm/vgic/vgic-init.c               |  2 +-
 .../testing/selftests/kvm/arm64/set_id_regs.c | 20 +++++++++++++++++++
 3 files changed, 30 insertions(+), 4 deletions(-)

-- 
2.43.7

