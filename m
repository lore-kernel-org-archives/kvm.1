Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807433;
	b=1ue5It1/CCqn3mVPj8SvnmPIlVf1pwpTR7DouiCop+vNNOpDKjG08ViWfA/zp9gm3kxh
	 nqDAZfpW931fgdjwk6bW9DyaUYfu1bt2y3RmtZqGLJaTrh9p3XTwJDowmJw1LRKpJO048
	 9EwdGgmA2l5U0duSEF3KlBqoo7o5gUJuVrMAX2HVK46fF8DWgtsRC7GQ0h4vAotiGnyTf
	 7gr6iUPQUCRniy0kyW1xUWvQaTAmtL//b06exCpKcyq9sMDh/LoGthUxULUgw7L8xxFVU
	 G3AhktT9CW43cSs6TT/T+RhyruSU++dDkGMfvk0P1TpQDH/NfZ6K4ZkekKekiBMMvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
	b=iT5YJwZn3YD0+WPMsTO8LKlmXg818iidL6hY5C9gxjj0f0F0QJhu2cdfgdeN314i4njj
	 wSrPbVeF6ZUBdwMlfCJTlNOVkOTG5ouNb6Juyb8o9QlqrI0iOIB7E0rHfd5rvJy+QuvSh
	 8oN5I0MQs8bs5xihczK7agkjKdw+aoK+l+cAi/LLMGN7YkNoTdwPibCNat75t7yBATi5R
	 BjB1U2Dg56XFx/9jXyFr0vq+UvbvgIWrYy44zsNgYczaMa5BGONeNNcm2pMBlxV+87QNT
	 H6JgPybQcG6v3CfQs7HSxWZYxufVvN/JTrjFOnafF5ldifVOc/qaSmFr8r+uFTZdU3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZjuDiYt;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABDD606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 09:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZjuDiYt
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so1278344c88.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 01:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807432; x=1797412232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
        b=uZjuDiYtvM12s+8xGY7IJlUviq2UDuZ5FYvZ1Y0tyJ749N8EULpy18DZQv1EJaCIbK
         qOwEvgdnZQJvHj+pgl18kAk3VmUs0Z7iiSceDxa71bQF4Pplh0E/Y3So29FyoM0wtQ9w
         ORE8uGo3akEiwocfgvNkF4NoiGP4wwt7XolH37WzeHGkbltm3TpJ2QDj6SVrLnfPXvDc
         J/zAugQByjpZhz3I/iVh5UQ1GAAN1CkTYdQj57wZ6IyJXGNp+7eVHrMAoso/kH49zaIG
         /PpHNHdXsKwXI7PYDOrrC3s5J8ew17Co64HdP+vTqm9xZ/G8k2iKfC4F+PQXFzhwlBef
         J3oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807432; x=1797412232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
        b=dzYjUXc4SpcwuaJnE0HjYm8Ca3M//RYbILkfVz6gKnQesetj6kgouOxkLo1bpvpcUh
         4arYnhgNft8octdPfQyazxi61wPbfDyA7Dl6fnfo8AcB+A2aoPzjkpimjZRz2tXIbfzt
         BSB3uVFYm7AnWFgFUPTZzmC4Oqov0+tJHyiU2upeVPZlkpNbmv7O36FAWsF6RxM/a/AH
         rpQ9saRC7bB2WaHjygPURYizYWNceGWg50avg4SDYveZSbfV55R47UW345eZ67Zijv1V
         3wP4AhFIGaTQQ/OgZF5rGIjogP791cbcpADPP2T0uStkEw35Xw4E7STxcuqTkHPbhSR0
         F3DA==
X-Forwarded-Encrypted: i=1; AL+hErEtneRmwhDz/NbPlevBs6E/n2ZzZDujw6CE1d50OC/KXHkETkxWBMfC/w7oYemThcv5pNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/6x/TO1hQwAMWkT/xyv6xIMcfIcXKVnOJGrxYKk6UUg8lEZg1
	xQLJotDBlBb2AE+CkkXuSQdtM7VRsdc7okD3mdNX48+ts9JemZrZM3pq
X-Gm-Gg: AZFdTZcYCsG3OBYBtRnw0K+rYdZzDvJKw5BoAgybw8ydq0WpTTlTzBYWGy2gVlmhiBS
	h5IVNcE+cCLNH+dvuay/KLsmupW8fSmGSMLEYXkIxcpFf7rF5oUnzTt96Si1k1UKJZmdMuPqIDv
	lDTkmD93fEnhceJON1x3okhM04wvKGUvAvDPf2ap3HHZwl4pHCy9RXhB8Bzyfvjgjz/bXkeJhPh
	Avyx27VO4duDJNz1cprZFCcnOM+UOe5/7ZZ7ljVdB5ram02Wk9ugOBIKM2HyU83TeY2rvcIyyNi
	7KjSTPPEEgA/TN6++miRyi7heutqhm/so59QMf7CElj+zGxHBqGuSSBZsA7QDGxumnixqbm08dG
	Eu/eoyF/wJ19UzBo1hOj0dZBjslfGYEkbuXAnESQufQB/zmi9AKZYgzAVV6reBmvIV0BQunEGTN
	1B8Cjn5Th3CXMuP5F9P2BIRPhAH/ujRqiV+guiSeA64OI7IWg5aNWRNGfInu9h3gIRgUJfdKht8
	N5B1W9TczoI+shG/rYtmw4UvVxIgljzYM+f6t2CHB22MuXlVZUCBwIKr8CBM6WwytQX6kVNKox8
	A19gOQD7iDtU7o7ch9Z0aq/GqSOmF0lWVzpNTK8rKw==
X-Received: by 2002:a05:701b:291c:b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b5fe7554cdmr1928870c88.3.1796807432455;
        Wed, 09 Dec 2026 01:10:32 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm7232662c88.3.2026.12.09.01.10.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:10:31 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] KVM: selftests: Fix resource leaks in the SEV and stats tests
Date: Wed,  9 Dec 2026 14:38:56 +0530
Message-ID: <20261209090859.205245-1-gokul02k@gmail.com>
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

Resource leaks found while auditing the selftests.

Patches 1 and 2 are both /dev/sev descriptors. The first is the one that
matters: every SEV VM opens /dev/sev into vm->arch.sev_fd and nothing
ever closes it, because x86 never provided a kvm_arch_vm_release(). arm64
is the only architecture that overrides that hook today. The second is
sev_init2_tests.c opening the device once per KVM_SEV_INIT2 ioctl and
keeping none of them.

Patch 3 is unrelated to SEV: stats_test() in kvm_binary_stats_test.c
returns early when the kernel reports no stats descriptors, without
freeing the id string or closing the stats fd.

Compile-tested and run on an AMD host without SEV, so patches 1 and 2
are compile-tested only - the paths they touch need an SEV-capable
machine. kvm_binary_stats_test passes 4/4 before and after patch 3. Nine
x86 selftests were run with and without patch 1, which touches the
library every x86 test links, and gave identical results:
set_memory_region_test and x86/state_test fail both ways, as this host's
kernel is older than the tree, and x86/kvm_clock_test skips.

Changes in v2:
- 3/3: the early return also leaked the stats fd (sashiko-bot). Jump to
  a label at the end of stats_test() instead of freeing id in place, add
  a second Fixes: for the fd, and retitle the patch to match.
- 1/3: changelog only. Dropped "mirroring arm64", which closes its fd
  without resetting it; say where sev_fd gets its -1; and note that a
  restarted SEV VM does not get /dev/sev back.
- 2/3: unchanged.
- Cover letter: dropped the claim that these are all on paths that run
  normally. Patch 3's is a sanity check.
- Rebased onto the current kvm-x86 next.

v1: https://lore.kernel.org/all/20261201090632.2482795-1-gokul02k@gmail.com/

Gokul K (3):
  KVM: selftests: Close /dev/sev when an SEV VM is released
  KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
  KVM: selftests: Clean up in stats_test() when no stats are defined

 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 3 ++-
 tools/testing/selftests/kvm/lib/x86/processor.c     | 6 ++++++
 tools/testing/selftests/kvm/x86/sev_init2_tests.c   | 5 ++++-
 3 files changed, 12 insertions(+), 2 deletions(-)

-- 
2.54.0


