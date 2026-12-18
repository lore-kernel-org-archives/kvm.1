Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605247;
	b=Ery7TArNsfIYTu33bO7fM3t4WOufSG5U4vyjRVAoj9QS6hbNz7AXgpZQvL0pxznOp+hW
	 1DxVX3ks0KkzmlCHN7ETrOluBzbr9AI+M/saImrGxW9z5dpy4uRfgyWYu9eFbf7F/VOiB
	 cuFWDx093P7Dp5sfXlGIo2i5ye7JLoBc8KQKkfKBFH9bw1WbHd6nTZeFIf7jSov7thTgr
	 9A6cKNXIqPOBH/diX9fUZ86dooWPWD9fUZ6ZWwTlLhgMA49IaVxP9P4Xk/bxAnv8zII/E
	 yszoawEyxyNaAbdQ/c/eKUPo3V2YHRmfhzpIFhKjewn5flDLpff0Z/3A/hiUqcZZhGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605247;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CQrkKpyCJjp2YADBRpsHkdsbIjKxlOvWJJqgPk4p5iY=;
	b=B2xDR77hJGZVv8NtcMmLxOf1EVkoOQkSyI1ck3nhsDqcXN/pgyL7nUOMH59weH48WgUo
	 TXLDirjiTZdRkxFYuTKKMwy0/IYp2v3Thcgmb8YQpLom9/CCn80GxwIIEb/2LDRarnwOe
	 nk2StL4djOK1Rr+hzqbkvXlhBsgwWlD4t4MqasVdMDMj4ar96jDFcMhkeqArULn28y1LI
	 xvpJ8a3dssz48CF0taO80l/lgjGwnz5F7egYvjH7H/un3UR04i2HUQOizrsPPnLrtRB4r
	 FEu2m/4ZHwrvkVWPYTBbEAUPQgcrhNZYNTPmEXcBmI6UhFv1DQef0nCiiwpmqZ7aHMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nafXJuOm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239A3606A32D;
	Fri, 18 Dec 2026 14:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nafXJuOm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797605247;
	b=BOzhbIzFpVcK5oXtX28Z9Azxn6qeqwYhTUpLMGCE+BoRvS6d499KnMb+CHfMQSS3NYQl
	 zQ18uJV/VxxLPhQUsswB4tp1gqxvoA20JK6weSpXwQe+a7cU+CBTmQ9uZdh7XTb/zTSOk
	 7RnvMroTOFIxR+3hT//4+Bjq4gLZf4qaRIrUiUvWzWSqMfBtNwwWGYKXgQ8/2ZA/d72XN
	 jVHHf12R94EtUodL1kCygMS2l0BjjHkJyd4XFqKGoOMMA0f+v0i49uExyL8nGmGlTNhHB
	 02oCkhLoWJURueurXVW1J7L9C7u67Qcd+ZGIGMnABafbTewFoALJBQsnKaBQJL6xmAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797605247;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CQrkKpyCJjp2YADBRpsHkdsbIjKxlOvWJJqgPk4p5iY=;
	b=QdgKVnQe1w9rSVP+vUJQkwzdadi209LmF8XFCmw+Ewt1atZoWxOH3yLqjjsMvQo/4XvD
	 K9L1NNY/f1YHQbb6LEM6Oe/hVJtYSInmgSxsr9fo4UKyW92ha8i9QUInpJOekcOD14kF/
	 /KIqq/eafv6+jzEBk1O09X3AbF3LbY3IyVilYp8XXnIdKlzzT1AXanuc9HUjXCOFrEml6
	 CQroztqjWru+hvLNGvqdXbE7cDAQdpTpsnw6xzicXQptoN+mrCVD5WJe5IraViuw+AXO1
	 h2Zdrwy4G4Cv54Ge9KndfbyJRqegGFzPZQjXtrZhw5StEGVbzoMvm/T9n/8qejAcGMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 869241F000DB;
	Fri, 18 Dec 2026 14:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605246;
	bh=CQrkKpyCJjp2YADBRpsHkdsbIjKxlOvWJJqgPk4p5iY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nafXJuOm6fbaINO+Zu5IUUdoKs43Tt5zkGVsBpfuYpZGUuvSgwKZGNVH3OON13my3
	 cf/CP4KOESjjZ3KxOk2wnmH/z37ThdLYT+LKTzHtWpHVIaM+y99hiMmGsxG5i0BfrJ
	 tZa5+aeW8tdteoXX+MnI4idH4v5YPMKZhNoYfj0pAZ9C+GwB5R2i7KuzoCFjcH9P7T
	 fZcqDvigT0LuaBGk0kCYHcKaEqZhsb9iE8tIYwkkBUzhHAPF/Z6srKvFeV/TtB31SI
	 gsBiLFgk+pyQ6UtpI+/Xv2nvW+bT7IR00A8hcoYAB4U6S8hO0Zy7FzhhU62I/sNDzO
	 lEBQaHLMfpzPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1983F55369;
	Fri, 18 Dec 2026 14:47:26 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Fri, 18 Dec 2026 16:47:24 +0200
Subject: [PATCH v2] KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't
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
Message-Id: <20261218-kvm-msr-filter-fastpath-v2-1-c57d1ac0b7d1@ahmedabdelfattah.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNzQ6CMBCEX4Xs2TW0Kogn38Nw2NLFVuUnbW00h
 He3YDx6mnzJzHwTeHaWPZyyCRxH6+3QJ5CbDBpD/ZXR6sQgc1kIKQq8xw4777C1j8ApyIeRgsF
 GyYr1oah4x5DWo+PWvtbnS/1l/1Q3bsJytzSM9WFw71UdxdL7Wcq/ligwx1yVgsSR5L5SZzIda
 1KaHy2FQGarOUI9z/MHAYZvRdsAAAA=
X-Change-ID: 20261216-kvm-msr-filter-fastpath-cb29ed569e3e
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Alexander Graf <graf@amazon.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605245; l=2162;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=bQPRJwFriC/4aZShShK/LSiDDYfGiR/H4ZCjTi/iLeA=;
 b=Detbwb1YL1BYeY76DtgT8tI1FuC0i2r/o65Z2pELTRAjY+YuR/hkjaBRKwm1lm4j0ieUth+pY
 XLMnunBJ1+hBfR+7sQMFgNDASF3mwsbEsSmNu+iFlo9UWnWl6k2wds+
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

KVM handles guest writes to MSR_IA32_TSC_DEADLINE in the WRMSR fastpath
without consulting the userspace MSR filter, so a filter that denies
writes to the MSR is honored only when the write takes the full WRMSR
path, e.g. when it comes from L2 or is emulated.

Rather than add a filter lookup to the fastpath, document that filtering
MSR_IA32_TSC_DEADLINE is unsupported when the local APIC is emulated
in-kernel and TSC deadline mode is advertised to the guest, next to the
existing note for x2APIC MSRs.  In that configuration the timer is
emulated by KVM, and userspace that doesn't want the guest to use it
can leave TSC deadline mode out of the guest's CPUID.

Suggested-by: Sean Christopherson <seanjc@google.com>
Link: https://lore.kernel.org/all/ayPosHeWqK0erOzy@seanjc-mac.roam.internal
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
Changes in v2:
- Drop the fastpath change and its selftest, and document the
  restriction instead, as suggested by Sean.
- Link to v1: https://patch.msgid.link/20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev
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

---
base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
change-id: 20261216-kvm-msr-filter-fastpath-cb29ed569e3e

Best regards,
--  
Ahmed Abdelfattah <me@ahmedabdelfattah.dev>


