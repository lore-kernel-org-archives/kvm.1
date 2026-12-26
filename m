Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272165;
	b=CEUGTbpj3cVxuQZcFJnKJoSHRbALXfcG3deigHESaIcb2u94csotLVegTZoI0pK4YEmA
	 4O0QBj0jaQeX3i3QtvwmnBag5hS+nuppoA7nYNi2MtKILHVZjSweBBwdYlvLMY24lPfPW
	 iKWX8hjEh9ZCNq1QoGaBviGoXlYeb4EfpsKPYg8DMIwQvKbeDR+TmjglFRrHTOd60pENw
	 JxSV1h8eguwfU325t5zA9ShVXptm/zCKgiQLIUYglp6xd+PMzw6W6pa4xIxR5RU5lH0Z4
	 pkdm3rzA+g9yJMUXJyV8fR7U5WN8Y2jTO19tPrJGgT2/rh9N6vYA7BZ8Gwl3RbRuthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272165;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=S/bx2Fy4Bq0HgyCLUP5G23RY4p9PW/Si9l1QtznQzFw=;
	b=EAB8JxZz5JAY7ZulvYlYqobhiRssUa9m8b00xVyb0vQ4XXcyRhgt0nUQB2NmOXfud637
	 rrFGV+qSu4WYWLRPXx+XD31vqm8BqQpnEQRWtkyctaF3JyUd72HP1bQeiXU/EdwIdrkLV
	 NugC6P1pCBREwjOVTVNy9bsz6mRXIgUiLCbbxTtOzU5BL0Nltn86UmKFYKooFxguFogbg
	 lQxXPwcm+KcT0/LETblP9n+wjZXCsiWGgBqOWLT8YcEuuuH0KPQ3/4zVKyYIXXmHnZNN8
	 +nx5XO0NKqOcYOhsg0X2zF3Qr4M+u0jCVrERLoW60Up6p3AV7mtCNI2zNQ/hJAjxW1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WOrQUttS;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5506560A5BE7;
	Sat, 26 Dec 2026 08:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5506560A5BE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WOrQUttS
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S/bx2Fy4Bq0HgyCLUP5G23RY4p9PW/Si9l1QtznQzFw=;
	b=WOrQUttSCdP8ddw/pPQZtNEeqDaYBZef5+4/c3mMFmccTCKHJshpUTg81NoDG5imVeDhRjLbo
	vErMBwUidNMmv/Ii+e4LkJXKgM9CeJxdID0CgVwtAbbEBwlfxgfftET1YB6gjiBxz1uXG+UZwf1
	KVpPeUfmOhtjnNnZI0p7aGg=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQq6jdnz1cyPs;
	Sat, 26 Dec 2026 16:00:51 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id D41DB40563;
	Sat, 26 Dec 2026 16:02:36 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:35 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 12/13] KVM: arm64: Document HDBSS buffer size ioctl
Date: Sat, 26 Dec 2026 16:02:22 +0800
Message-ID: <20261226080223.1666764-13-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261226080223.1666764-1-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)

Document KVM_CAP_ARM_HDBSS_BUFFER_SIZE, which lets userspace
configure the per-vCPU HDBSS buffer size for hardware-assisted
dirty tracking during live migration.

The capability applies to dirty-bitmap mode only. It is rejected
once the dirty ring is enabled, and a size configured before the
ring is superseded by the ring-derived size at vCPU creation.

Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 Documentation/virt/kvm/api.rst | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index 1bd73e9fad53..fba295384e09 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -9221,6 +9221,31 @@ enabled, cmma can't be enabled anymore and pfmfi and the storage key
 interpretation are disabled. If cmma has already been enabled or the
 hpage_2g module parameter is not set to 1, -EINVAL is returned.

+7.48 KVM_CAP_ARM_HDBSS_BUFFER_SIZE
+-----------------------------------
+
+:Architectures: arm64
+:Target: VM
+:Parameters: args[0] is the per-vCPU HDBSS buffer size in bytes
+:Returns: 0 on success; -EINVAL if the size is invalid; -EBUSY if any
+          vCPU still holds an allocated buffer (including briefly
+          after a disable).  Setting the already-configured size is
+          always allowed.
+
+This capability configures the per-vCPU HDBSS buffer size for
+hardware-assisted dirty tracking in dirty-bitmap mode.  The size
+must be a power of two in [``SZ_4K``, ``SZ_2M``], and defaults to
+one page per vCPU when not configured.
+
+It can be set any time HDBSS is off and takes effect at the next
+enable.  Dirty-ring mode rejects it, as the size there is derived
+from the ring size.
+
+KVM_CHECK_EXTENSION returns the maximum supported size (``SZ_2M``)
+when queried without a VM, or the per-VM buffer size when queried
+with a VM.  A return value of 0 means the system does not support
+HDBSS.
+
 8. Other capabilities.
 ======================

--
2.33.0

