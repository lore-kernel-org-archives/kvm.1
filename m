Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022693;
	b=ICNbor9VTCCdEFa2nTbR8ql+swwmmdhbQmL6wo9bcArKE6kaKrFCHb2NXRc/NNwZXs0p
	 vsUpxIJjv+0guil/u+//mBk0TGP00nE7xnoGk9RZGlRLr+pIFu3jjPwJtlyPdxGf/srD2
	 QSy7xSB6i/FNWbRGJkIn2zXSDpJrOzDbPQSuRRg0A6s8+tvnsBn9Wl1GK1i7ovuufVlsz
	 BJWNqTwE5Hb9ac3Qv6nkbhN7cvM7VTl8bQIG3L7Ypv67Rw4rPasHpIcEtT205oZj9cFMa
	 hSy2PRNw243C+jHvhe7IZg6TbDmXs2NR60ygLBhENYN6NbMuwNEDORkVIe0mIcElZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6WXRtnw8Rbz1tHcSQuPcuGjkUvlTu+a0Xt3s2X17kl8=;
	b=r+38vgRTKkKDazLOj786jb49R9oEp5WhKfkQuTrhWLe2jckKYiA9xkgeragEKJJo8eWK
	 jAbtFXozvMsVQep/U7ky1JBtt54DMt0RLLJv1j38nO+F9wC19pAfyU1pYYJ9GB0cpthBp
	 30V9F73Km2Gz820Fd+D4STolQrFrFfx5ZLGZopbAtRbt0G2/QFXLCIUQV2/lBeZ6Xub8H
	 3YjgXQGulQgH+zVX0lEICV4G2K/eavlRrFfZgBGKymg577QJsLRudyIVSWCVqVqMnQhc0
	 75zgZuPrqhkBvWAJQU99ZUuFkpMbA+akQwG6v65qRghU+xcXTG3IfNFzGkJQfTrFEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0pHIW8F;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE45C606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 10:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE45C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0pHIW8F
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso12255925ad.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 02:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022692; x=1798627492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WXRtnw8Rbz1tHcSQuPcuGjkUvlTu+a0Xt3s2X17kl8=;
        b=w0pHIW8FlctXHDqXUvXvlgC2rQabfZAp+tn1k2kS3VAPhayIExaGxOMqWWQUdgmLOi
         EBKJ7kbFD2Gj4fcudGkZMQmtNZFTyX5BhXDQ4rq4V26ilLXE3dVt+q7xy2iCWRmcHqkY
         8mj6omIE6e15PV3fC8un98how2B7tMQPEC8K8jVatpkweqHR2SnDj3woi5dO8DPDVw5B
         kKMuytuXs6V3Wj6ZYVypSX/dtN29OHXLSFARnCV+5kHINAMgapj/Y8RodW4t3M+Sj4ON
         I2hW3H+Yhaf4eNF6aGrRbUfBZi11gAqi4kwobdMgocqdVicT6UFY46wM6MFGNhaB8cDm
         FwFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022692; x=1798627492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WXRtnw8Rbz1tHcSQuPcuGjkUvlTu+a0Xt3s2X17kl8=;
        b=E7j1rADcMlgzdneIn8H7iYnkQ/0RrqvskHcf3D4FoYJ+5LVgBUOTAz2l7uee6jvaat
         qWWDlgwvofCUkk9seUbiABQNjrx8gjlXuNc7Qw5nEeVNb1C7SOyOvla4YLJiK63OtN/u
         D0FyRpc+nTtqiQoYhu9F35mY6E/O7k8RkpMyMAtqxVV1S1+oBHamA+wBxtKW1xx2bR9s
         +LYiH7Kmp6nBWAAsndLkcJzzP8eIIhKX+8pmTRGLSZMIUguYhzsVTlcakk+iI2RWpkqw
         ouStGkUq7eLW9lNyXwbv+hxL2H2pxgB112Y4rKaG9hUcM8oqTJQcJ9cTAZggmbxYhX9G
         /XOg==
X-Forwarded-Encrypted: i=1; AL+hErHdSQh7xw3XehMIBmYZfMzWyzN1EFY/+/DF5/zIzuz6kk+N9KPCv8bv9r8/7GcsYloSPs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0rmS6dmAdIH+oJzTkzOmqNWtNwNwF9V3MJuwZJoST3dPSc4hN
	UhaG51Cch993sOvOTa3qC2UD7JCGNAOxkJRT0Ao/3RqQmB8bOtxIlnDx
X-Gm-Gg: AZFdTZdn4iG4qnwftAbflLNwcucrDDxlVVs0Sn7+s4T5q4Y9sagg1YAFOVCsjk8jE7W
	ZvXElx/bNTbeeNfMh7rrdKoP39jhAeKjnVN9JYrVFwsckWQRyTnwYWkdMQV5KEkV4LKSfb1kHiD
	06STbQfLq1XAmaqVKv4qMD4bO1RoKmVFdReYLQhbR4WxzYWChZDOQ0J8QgDzP8RlJo6RHumlnLN
	czpmkgsj+iChK4kkvZrKnf7cd6/VqEK9W7OjnL+56AHAuc9qbjiLHcwMzrB2DqkVLIzzcIuM8z4
	xLJpvhEbyEWGacC2Fp684V6YBK9E/WaQ/qyB435LmaaqbbK7LpEy4V4rjuopkH1rpScDtl6SvPC
	oeq08RdEPEDHmq1S+aJoB8LwGgcmoXAjbA7jgn3j4aLuGPMgBo9S2dygiPT9bi/DFs4n68mqNZ1
	a88QwJdxctGVP9y30+bcTd7n8dz0dYtqaxHgNzhejCGIW98HgPm4M7Ab3Ij0evsTTuupxIRh39q
	lJZFvZBEY1+FQv2Z3AdktLlhR3ZFL6jNzjjiE/ovMFqhmlSpdwspFVL/BIyZoOh//MQxd+J5VOr
	KeiVSV/p3g9GmntQJGOOh5QAF3iEhn47c0U+YFumYV67kUnL2GtlZkUOqSIQeU12G7s=
X-Received: by 2002:a17:903:9cc:b0:2f7:5605:4f10 with SMTP id d9443c01a7336-2f772373befmr50218795ad.57.1798022692016;
        Wed, 23 Dec 2026 02:44:52 -0800 (PST)
Received: from LIKEXU-MC4 ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm36740135ad.18.2026.12.23.02.44.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:44:51 -0800 (PST)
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
Subject: [PATCH 2/2] KVM: arm64: selftests: Accept NV DoubleLock compatibility writes
Date: Wed, 23 Dec 2026 18:44:42 +0800
Message-ID: <20261223104442.76038-3-likexu@tencent.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223104442.76038-1-likexu@tencent.com>
References: <20261223104442.76038-1-likexu@tencent.com>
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

From: Like Xu <likexu@tencent.com>

On hosts without FEAT_DoubleLock, KVM intentionally accepts a legacy
DoubleLock=IMP write on NV vCPUs for migration compatibility while
keeping the field NI. In set_id_regs, test_reg_set_fail() attempts to
write IMP when DoubleLock is NI and fails because KVM_SET_ONE_REG
returns 0 instead of -EINVAL.

Validate that the compatibility write succeeds without modifying
ID_AA64DFR0_EL1, then write a genuinely invalid value (1) and keep
verifying that KVM rejects it with -EINVAL.

Fixes: 49da9872a6a6 ("KVM: arm64: nv: Don't erroneously claim FEAT_DoubleLock for NV VMs")
Signed-off-by: Like Xu <likexu@tencent.com>
---
 .../testing/selftests/kvm/arm64/set_id_regs.c | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/set_id_regs.c b/tools/testing/selftests/kvm/arm64/set_id_regs.c
index 1d2cc25cb3f4c..b81523b98797a 100644
--- a/tools/testing/selftests/kvm/arm64/set_id_regs.c
+++ b/tools/testing/selftests/kvm/arm64/set_id_regs.c
@@ -425,6 +425,26 @@ static void test_reg_set_fail(struct kvm_vcpu *vcpu, u64 reg,
 	val |= ftr;
 
 	r = __vcpu_set_reg(vcpu, reg, val);
+
+	/*
+	 * KVM accepts the incorrect DoubleLock=IMP value exposed by older NV
+	 * implementations for migration compatibility, but keeps the field NI.
+	 * Verify that compatibility write, then test a truly invalid value.
+	 */
+	if (vcpu_has_el2(vcpu) &&
+	    reg == KVM_ARM64_SYS_REG(SYS_ID_AA64DFR0_EL1) &&
+	    mask == ID_AA64DFR0_EL1_DoubleLock_MASK &&
+	    FIELD_GET(ID_AA64DFR0_EL1_DoubleLock, old_val) ==
+		ID_AA64DFR0_EL1_DoubleLock_NI &&
+	    FIELD_GET(ID_AA64DFR0_EL1_DoubleLock, val) ==
+		ID_AA64DFR0_EL1_DoubleLock_IMP) {
+		TEST_ASSERT_EQ(r, 0);
+		TEST_ASSERT_EQ(vcpu_get_reg(vcpu, reg), old_val);
+
+		val = (old_val & ~mask) | (1ULL << shift);
+		r = __vcpu_set_reg(vcpu, reg, val);
+	}
+
 	TEST_ASSERT(r < 0 && errno == EINVAL,
 		    "Unexpected KVM_SET_ONE_REG error: r=%d, errno=%d", r, errno);
 
-- 
2.43.7

