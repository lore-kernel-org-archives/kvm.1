Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407071;
	b=dgTMMYwDQxjZ0zOQ+UVBgU7dOplLlrFUrF/X8ISlmqUffyLZoNUmkdZHmvb3O3DjNFNx
	 WI3JgzyO5YEmoC9NNCh6eX7TelLtSQhRAxU4QhpiM0+b/o4zVTW461GJXduCLgk86QGKy
	 vxq9Gsxv8BcOitcFx19B+q/QyST8AkuRYpMjdIQHbVKu7XIcLdqV4apAgHgxPIG+g1rnf
	 VLycAgAq7ke+RV7rcnGtNvkosWseRtEqBWFxe0nWBVU/XMeqWddfFDV0m6okYdc3IDorw
	 CVHO07LdQN+f8wgSvJvFv9DYt+zZxfstH5rQtSsyYn2BVYb1ET9oSaq496G13Azjnhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407071;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=tHf8lZeUQYAx4LApC/yaszJw8HjkEdIL+qXPos5LS3o=;
	b=chVJmICtKXp5QUkwxek8J/qwBznMDO4PTcQJfHViXfjPS5CTlD0cbLsnlFE5RTJkKHki
	 /zP9aU2PJ70d4ZkieMEeuIrbre9/qJ8HzaBcL+iS2f3JhfzA9HEBJNWuEtSJozbk6BK8G
	 BvRGjQz90zxXuxJTbIWvOXnxLlobs276Y9akDAe5cY5QEtcZoC2LZEOIcU9cQRAcbbz/7
	 B1u3mPRd2hK4GT0c0Uuzodbl/7+eiZj1R7oSNYlatJ7S9h8VYzxAi/wGtcg1VXu3N7/gO
	 KrC5pYM9g92wf18WIkkPxZA/Himi3opNj9bUCHkOviqAnNuwzYUU4B6CQ6mA1LlBrJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F1yg8ffZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DA6606A32C
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 17:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DA6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F1yg8ffZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407070;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tHf8lZeUQYAx4LApC/yaszJw8HjkEdIL+qXPos5LS3o=;
	b=F1yg8ffZRkCZtjMBIxp8KytTGtvhQjA2p8E5hq9d26Kftdvoi+vSx+6XJl2uTtrXJgXVNl
	mIaaayiS5VmFGF6uGin6x2X8fG4kW1raCWskiX4w0ZCLQfJSkUGuKraXmJ9oja+unwxSkv
	xgsMuMIprOdAf/EZFj3T7V1q+i4q8AM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-615-ESxtHZOePmGKUrzGwZWeBA-1; Fri,
 4 Dec 2026 17:57:44 +0000
X-MC-Unique: ESxtHZOePmGKUrzGwZWeBA-1
X-Mimecast-MFC-AGG-ID: ESxtHZOePmGKUrzGwZWeBA_1796407063
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1D06018F5F0B;
	Fri,  4 Dec 2026 17:57:43 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5FE6618019CD;
	Fri,  4 Dec 2026 17:57:41 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: maz@kernel.org,
	oupton@kernel.org,
	kvmarm@lists.linux.dev
Subject: [PATCH 0/4] Fixes for various kvm-arm vulnerabilities
Date: Fri,  4 Dec 2026 18:57:36 +0100
Message-ID: <20261204175740.2153746-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

- Bound PINTID during ITE table restore, avoiding the possibility that the
  guest plants an out-of-range LPI INTID in its own in-memory ITS tables
  prior to restore.

- Do not blindly trust the vINTID field coming from KVM, and reject
  anything that is out of the boundaries that the hardware ITS is
  configured to support.

- Add signal_pending checks to the scan_its_table() loop; device table
  entries with num_eventid_bits = 16 (or 65536 EventIDs per device) are
  valid but takes a long time to restore.

- Remove quadratic complexity from the algorithm used to prune IRQs sitting
  in the AP list has a quadratic complexity, and simplify the locking while
  at that.

Thanks,

Paolo

Marc Zyngier (2):
  irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
  KVM: arm64: vgic: Linearise AP list pruning process

Raghavendra Rao Ananta (2):
  KVM: arm64: vgic-its: Bound PINTID during ITE table restore
  KVM: arm64: vgic-its: Add signal checks in scan_its_table()

 arch/arm64/kvm/vgic/vgic-its.c   |   6 +-
 arch/arm64/kvm/vgic/vgic.c       | 175 +++++++++++++++----------------
 drivers/irqchip/irq-gic-v3-its.c |   3 +-
 3 files changed, 94 insertions(+), 90 deletions(-)

-- 
2.56.1

