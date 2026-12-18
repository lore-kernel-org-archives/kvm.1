Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627607;
	b=3rq4k7Q4/FqChMrYlaAYPWbvnr7rg7iaVaN4A4F2dm3EDcS0RLrg/Bwqe3XAD0fbwNm8
	 OgdOZc0zHmPoGs3JeosrUmNsP3SeRxq40FdY4WvKjX0TNFppI1MymW4DrN76tAZAJ8IgG
	 C2eHkrJpqAIpUxynPQJt01fzEhp9N3YAgrvyUwOD5apz4LnC5zC3WXxVo/dne7WBkmv+e
	 dU8/ytt6s6IN4hr8vaeRGsvgr02Hr0knvVOqucZ9KkkS5GDqi71U5IPktbTenufh48vS/
	 juD+sQ6D52mk3sc6LBzk+AR5MzwVip2J5+/rYt2w7CMTVaXPLrJ2+Y328s17+XsEcJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627607;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tf5EW4gLJjFIZwzNrFAe5a/7lPscB7y+BTCMIdfCZ00=;
	b=kRr5nO2tzFpRzNKLAeJhHjlrYkpe867KQp5vqdLAoAq4U9jc88VjHdtylzIlzkQjYoFc
	 80nHGXL6viJlGCKiHSYdhmW0SER7Arw4LHfHuSo2UpFrAC74juhW2pzEeQKsgtf2DSEfq
	 Tu0tIjEgKy1k37HWFBcz3cTPxCg7olgaMTqB07Ul5gWyYXPMRWzTgc+uxq4swSwlQaM7y
	 ix9QhSdph90boO+zc3r6QLpKuc/bS96HtWTWbDcdVA2gTFSn9QmOg+VHrSVLuewrLY15T
	 knr9FxvEJfEJcZ1Z++O7ScAQEHcAZfmqcGGIHxPb0C4rqSvwEGxo049OE/jgVTdtIBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AETkpXfW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DBC606A680;
	Fri, 18 Dec 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AETkpXfW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797627607;
	b=art5K7GgCblhQnmCXUMxA+Mc55aNmuC3Qd7djjsVe5Nbtx8D7XYluQ3EYkHqXvjk1Hfu
	 Wk2Hfe+GBfQU7+jrHkmHjhentZ2oy1Bg+U/lXOSCq5x5kxjhYsCiEymKsRrVHr7kILmu+
	 OQhssLqmkINt4EDNR3LfelVr6aDD+LVWPtL7DfQPi8tTi4rqScn+41kXjrA/G3PEXhbif
	 D2+tvEvCRpbky/XdxVWh/URdLO8dxXyAKdXBJkv02BxK0Q7Rbckm7BoXk0BK64RvSC2NM
	 fA/NprIeOpJCWCtB/KhuRxLEx3BWAR1RpmmaNEZBM/JhOY9gw+RCzDs3XFaS1dG3kGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797627607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tf5EW4gLJjFIZwzNrFAe5a/7lPscB7y+BTCMIdfCZ00=;
	b=wFnRiqkJX5j7Roo37yX9TRIAO5NcHWZH8SFFAt7LAgZkztuQWEtj38Wmu/og4NENgcQ7
	 eJGL57CoL5RJgoLJGZm6EBoMtDOiobFFi2c/+FLnSL7qQfliX5vG3wSwIOumv4grXCL5I
	 U57k8YX503N0PnuPdTc/UdqpTFd5zIBSiyGt62oSBre9rihe0C7AmOP0Ge6HhcRj7/40I
	 Gwg6GMgKm8H82H12aWBp+VPUVl3mFKH9WNh1506ZEhehz2O9KIfOjEVI9xrGbb4H4C5Zy
	 omUYCZUR+Q90759Qb2tBoZoxX6ObUq9w8HBpu/Sj9lzK5zkClzVGEkfMVtWBxvczuXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE8441F000D9;
	Fri, 18 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627607;
	bh=tf5EW4gLJjFIZwzNrFAe5a/7lPscB7y+BTCMIdfCZ00=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AETkpXfWv8Zunr35alQ6yxGNBUG+OFwhcJBGyHCySb0myXzgJKyHhlSIUBJCtwP1D
	 QEKgCBygfDGZG+qlc23JGweYflqpoZTjFuJMI54ZiH3OzegoDu+KHbHMePXnx5rP0h
	 VjQLPQJ3d8pssZDcKaV7Hu6jc0yLSahGCh6xqbfTSbvQqkdXEjjb7BaIjaa8FsWXv4
	 6j+piu8MB1rXH5z2yQwmjzrPqBoXv998MftHa4OSQ/HddLL2w8+NWXHNwy6LiADbGz
	 t7tyGqhWtGkL0s206YR6T85XsKe9kFaqZcMEN/Kmg8pnStu1EROnSbM71kiMusAwdh
	 8ImX8Q6Q/dHrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49D8A554E0;
	Fri, 18 Dec 2026 21:00:06 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Fri, 18 Dec 2026 23:00:05 +0200
Subject: [PATCH v3 3/3] KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't
 always be filtered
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
Message-Id: <20261218-kvm-msr-filter-fastpath-v3-3-6ad3cd764325@ahmedabdelfattah.dev>
References: <20261218-kvm-msr-filter-fastpath-v3-0-6ad3cd764325@ahmedabdelfattah.dev>
In-Reply-To: <20261218-kvm-msr-filter-fastpath-v3-0-6ad3cd764325@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Alexander Graf <graf@amazon.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797627604; l=1753;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=vrm9XTt1XAfhRbNrdtniHv5uIZQbYMzeD1RcH96CqxM=;
 b=AUnVRI5mUBBUdtSN3AnzJPbrN+SS0+Z7eA4i3sjTKs2Pp/OIoUa0PCm6RB4RoAS+WmPlcwLka
 j4ExX4Hnh27AofQs73JJWyvPQ/2pGTMbLQ35EFr2M5q7atkbNUqKYMx
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

If the local APIC is emulated in-kernel and TSC deadline mode is
advertised to the guest, KVM handles guest writes to
MSR_IA32_TSC_DEADLINE in the WRMSR fastpath without consulting the
userspace MSR filter, so a filter that denies writes to the MSR is
honored only when the write takes the full WRMSR path, e.g. when it
comes from L2 or is emulated.

Rather than add a filter lookup to the fastpath, document that filtering
MSR_IA32_TSC_DEADLINE is unsupported in that configuration, next to the
existing note for x2APIC MSRs.  The timer is emulated by KVM there, and
userspace that doesn't want the guest to use it can leave TSC deadline
mode out of the guest's CPUID.

Suggested-by: Sean Christopherson <seanjc@google.com>
Link: https://lore.kernel.org/all/ayPosHeWqK0erOzy@seanjc-mac.roam.internal
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 Documentation/virt/kvm/api.rst | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index 03d5e1241196..f454033badda 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -4355,6 +4355,10 @@ an error.
    x2APIC MSR accesses cannot be filtered (KVM silently ignores filters that
    cover any x2APIC MSRs).
 
+   MSR_IA32_TSC_DEADLINE accesses cannot be filtered if the local APIC is
+   emulated in-kernel and TSC deadline mode is advertised to the guest (KVM
+   may or may not honor such filters).
+
 Note, invoking this ioctl while a vCPU is running is inherently racy.  However,
 KVM does guarantee that vCPUs will see either the previous filter or the new
 filter, e.g. MSRs with identical settings in both the old and new filter will

-- 
2.55.0


