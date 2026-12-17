Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504018;
	b=m3nxr3O++ARc6cKRKGDHeDZkqtAhkE4Jqobu/uSNxVT6LqFfszUKD5RY63UsN2SGkOjB
	 +MspLVaGnLnG/wbO0jB8uJasYA93jy4pU2xOscjepRHf/qJp+Imm2HtxuQaK0UStNC/AK
	 N4i/4S6ewtm8kjflIjp/o/dZSrXIoFdpNH30uTQrJ5xcFjSp3ApjCyfZZOlzIZj+Z+J6S
	 Uv6/Q4jTKOqb4g95ZlHvCjD/H/e1i8fTsEA6gZVGBxoD9erekJjOPXesni9IXUVvWOBDy
	 8Pc8m1oC4QZFVr5Ts6a7i9PJbBAEsqRsOI4h1EZC3RFqh9klSFhVO+U1hTf2u2GNj4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504018;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zlssdmp/SD6cr57ULMYGM+U+YBA5rkn1wJ3Y0shDcXA=;
	b=RxxNIflS3jHs/VtqkAaj8UF4SnDoYUsyXRwUhuVoNwNsbD6H0K4kdrbpO54d0QD6kCyX
	 Gl3hD9l3LrhsYKCN9TGn84S9PG5YQ5DN8tRIu0/nABcaibGmo7J9rfG+tazq9qNcoN+4J
	 zq/5o/VjBtam2d95wsXD4VDhY9EiYJvZRu4/I9nX3mc0/ottGswQXJvCpbdIiPtpCvXGG
	 tQHeIaS1MarvBY8kv1kegdp01ol7UgLpfWKHBaYgTkDrGm9q5xEeHliayEMPoUo7x7198
	 3cBudHlCtUQqxS5m4tvvs/cYa0kCNOnraiUKYEszVQHpXskECTrgpRRoaAnjKZgUemQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXetFGQb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4047D606A31D;
	Thu, 17 Dec 2026 10:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXetFGQb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797504017;
	b=z5EhRb4o83A0gCJ8QRPCfQtFADDsFc+baPv+ysSPQFeTgp5OdnBKVr2A7CpPvHBj4XIV
	 LacxxApyUQHS/PRjWMwf2B2RbYXeG5XkJTSmpRSYMxA9yFfB8FAmW3gjXpn7msSfnsa72
	 /r7gwjKCNJnFZVbPucoJ371XN26ZtiXdCzg+NNJxAxA70/pDdGIkMBMmj/vJLbnMCCqew
	 6NUpFjZsjJ7ytR8RdNVuiDUnxgeEr8QbP11QyqRXkrA2dbRk7UrREc4ER8YuAXBeFotgJ
	 U5wtx/rRiPeJfqBD7h5RxjGakm/kbSMl4PgDOHDLn0UFMCHgTHj969MusAEZLiQgTIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797504017;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zlssdmp/SD6cr57ULMYGM+U+YBA5rkn1wJ3Y0shDcXA=;
	b=E2VVrW8jmMNK6Am3/SiMSwGwMJPMpoY+NjeLSlQPsk2Dff5I1d+QTUu2NVwgu+vGH3jq
	 AVn6ynSZi5J0UhzNUQ3x41i6z10Vs4UVDPOak6Y4ky+XUV1uWj/pwNIj4mgU4m7Ov6WLg
	 mGGxU9Cf3BqNIbmGfbYp3ZWnAEY+ZheTpzrI40gY6Kq2foRn14cF/ofu4v+GjO474lCs9
	 A3WO8Kah4DfrnB/QyXc6V6oQUYkiLWStxUP7yu9n24kcKX37qLQti9Xp5pkx8tOH4GF2r
	 br2JoHeXq4uxjYAFF8WHAGbsJizYu5MMOPrwIbbVMUgJxcrZ5wdI+xqQJaO9aqx7HPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 560B01F00936;
	Thu, 17 Dec 2026 10:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504017;
	bh=zlssdmp/SD6cr57ULMYGM+U+YBA5rkn1wJ3Y0shDcXA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dXetFGQbHgxDakBBC1sXuZdmeJ0s6w2JmIBYZuUurtmeeRtLPXZjXt6blZCO7KDuj
	 13Um+Ucevh+6AtkhplFWFrDhV9ft4ID3Wlz4TVoE1DdgV7aMJyEo2V+gcftTc54iwH
	 5ZqxQ45rKPCIpDi/o6I20Rk1SjKcY60K0xxbLwBOoCCjVO2ezJxyV6d/ReTR4JUEZi
	 yUg0JHvaKSHoBMZkfkum97dB+9FeIfSPi/LK9vZIhtZPhPsZRZ01wgNLxQq/JBgJ3T
	 /yPk4D5XaxGoXEYLYDr07FemC4MjVsx+4OOthVf44/hMxvC4JbQ0T4LbjRkz3p18yi
	 At7ZkSOXZpmsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC2B354B97;
	Thu, 17 Dec 2026 10:40:16 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Subject: [PATCH 0/2] KVM: x86: Apply the MSR filter in the WRMSR fastpath
Date: Thu, 17 Dec 2026 12:40:13 +0200
Message-Id: <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMBCE4VeRPXfBpBiwr1J6iHHUbauVbCqC+
 O7G9jR8h/k3UkSB0q3YKGIRlc+UYS4FhcFPPVjabLKldcYax69l5FEjd/JOyOM1zT4NHBpbo61
 cjSsov+eITtZf+f74W7/NEyGdOdr3A/+nrPt7AAAA
X-Change-ID: 20261216-kvm-msr-filter-fastpath-cb29ed569e3e
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Alexander Graf <graf@amazon.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504016; l=1369;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=fcPYraHvtvmWHC6p1jSis0h9q6sl7HML8P6wLF5IgW8=;
 b=5OPq1/6KZEcNp3b3XgpFEJpyeu9SxTInkZh6i56ZSDZIqP6AIWd0ragoq3G5wExF1j3Bl5SMi
 l2FMvfK8QaJBwVZ7qNY93JlbyO05eobsGVBxBFuNth0pmMp+9vFGGlR
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev

The WRMSR fastpath handles MSR_IA32_TSC_DEADLINE without consulting
the userspace MSR filter, so a filter that denies writes to that MSR
has no effect.  Patch 1 makes the fastpath defer to the full WRMSR
path when the filter denies the write, patch 2 adds a testcase.

Tested on an Intel Core i7-7700HQ (Kaby Lake, no APICv), with the
patched kernel running in a KVM guest and the selftests running inside
it, i.e. with KVM on nested VMX.  The new testcase fails without patch
1, as the guest's write doesn't exit to userspace, and passes with it.

The x86 KVM selftests, built from kvm-x86/next, give the same results
with and without the series.  Also built with KVM_INTEL=m, KVM_AMD=m
and KVM_WERROR=y, plus KVM_SMM, KVM_XEN and KVM_HYPERV.  Not tested
on AMD, but the fastpath is common code.

---
Ahmed Abdelfattah (2):
      KVM: x86: Apply the userspace MSR filter in the WRMSR fastpath
      KVM: selftests: Verify the MSR filter applies to fastpath MSR writes

 arch/x86/kvm/msrs.c                                |  3 +-
 .../selftests/kvm/x86/userspace_msr_exit_test.c    | 46 ++++++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)
---
base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
change-id: 20261216-kvm-msr-filter-fastpath-cb29ed569e3e

Best regards,
--  
Ahmed Abdelfattah <me@ahmedabdelfattah.dev>


