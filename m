Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116003;
	b=aQtixHrUOf8kPVLMOaIgKdcVRo+buQXJsMm9NpO0iq4QFsniyWj2OpWv9c4Lm0g7eEu8
	 oCT28WBu+dASkv+FNfqp/0WHjJBBx5g/fp4s/hatF4Wr7nmrlCyrUTkl6qe2Iat5zY/YA
	 VYs9CgvOJZf/lhDzIcZIGbcb7yT49yqypJZI7XaUDnGxJoxxaLjQbJRo6WM77V+Y6pSJK
	 jiSJcHZ9UttvYVToflbnOZWrSRAGlP4TjAddkbMDeL9QsuuPX+RoemsYPCrY6AW5/VlFA
	 gpv6fdFE3I3EVBpEphNYhg3XFK2xGQPIgS1dFwvMSrd9DxnHEaJAw7T8w+OHsWDME8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
	b=FcOOw1vLH9RA21IxkiWX7c3wVcrxB7DQASxnqkmitCwzrm/QXT+Ax3dBw/D5RTyY6Rr0
	 ojnE5ivQ+n3ArXBMwtIaRZ8thPjQnr/xRrOf/7jAByIWleYQRQ47WT5Zj91ODfFaIMg45
	 VEWpHCQVmihvFsS5tN3oilQ3HsPbu2Zef9su9PxkavHSSk0OV5lT1z7wTMzeoytn+L9e9
	 3nmbahF/4tccPbsw3tEYpkfvmPVraG7kBoyg0203obSAxucq29pa4FfVXjO2mR9zp/HFu
	 3lAxTVcdR2ezyXj+u0qAjEm0hA344dbvUtqtQ/ZCxBd4j/nAbh4U4xbpopEQiGjJj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMHzxgDr;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11AA606A320
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 09:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B11AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMHzxgDr
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso7197816c88.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 01:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116002; x=1796720802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
        b=iMHzxgDrUkz2Cho3NaJojpf4pv+sF0TBiIWXIWgCOAF2qdtSevXG+vuNVs5xYU3y+q
         EN0jgkN3HGKyi82fNMS6LfSAfqTontloctmhG29vYAr8Vnga0Yx6XyeBHrX1W80HXa4P
         j96zUPku9UTv2gu96TFXZ60HDJfTP6Ua3q4rv5EOSeqGz1PuoMmFy28Phfr865p5THjO
         A4736anAKezPELP/ygzVIYXOpHUXh5aiD7SXilCLUdQwsy+e7hpXleqQTV8MmXsEX125
         N0Ex+z9jgNYM9kUPm4UqJaamTWGLeYYZnyYtijW2tSpNIh206eGIdABJ2oTm2EdAR09D
         98CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116002; x=1796720802;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
        b=DSfSJerh6LDYwiv8zfG955Hc+XMNEPHoE4W+S8m6S94dkRdbB6X9sGR2tceBAVmX5v
         SoIAnjwQfg4OEv6pn7BN+RE2/+MSj/cVKWdSeFcIvzxui8UmGeVuBldSeYxMXzUcfNg2
         H7cEoYv26fdSK30/kF9osr5K2fzLyiQr75huk7GgzqO3rgvyOnxb1ka0OHcfa3vRhRjp
         yr6vchSAoaPEFPlG3Rcb4VupFoamxlm2vPgON1zEzECyRl96Yl29KTh8i1Q3AvFr9N7g
         WPjL+3NqJ3lsiBa8YAVlID52fLWWHTAW1nNU7xWO5E7zkaPP7ur6WsbH1n7x18Eruj3q
         PQYA==
X-Forwarded-Encrypted: i=1; AL+hErH8Q/qxoyUCCkpLeUsxfn790W/SKaxCnLV9kbyjDKBZdyGl3H1bjG9jt44NV0pLHG2Mpkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z98MV+vnkcsYhv9+4PAtf2NpKIXv/AUBYuH6pDKQH6DZzoy9KIX
	84aBMeRIk4mMHP8ZTKdD7WjIZ9Pmetrrk/jTVMay56+eXnSwHQNZzZez
X-Gm-Gg: AZFdTZeZ6NIGmcuXiUy1UHuRSbYCSRhrYi8xE5/MQB3B4Q3s7CzNuWTQJSF3MW0UFpB
	ce3X3YMabGRTtAb9cMKbtrrVEPWUGhvi1Hh8ExkOnzkeJdhsuvIbmc2aE38/bOqZse2leWwSPJQ
	7RXKuZKVTgpBtx1nACyJ9DAMUpAk1IGm6qKgoNnUy/8DkaM3kGI6i0brbGBi8v93i4LhrTj3tfu
	O9I4HHJEXNdUPkX5rkQ1c4gc3u82hjTdTUMdznFiCulF2YTEXoEo2yDLJyx63RZ2NW+qDGysgVQ
	3SmwxXVJ/NohYhRziWEcSf3CDzjA/LeT6xypxwVS7g8/i0TtVSkUBQFSIy9rl30czDquQzWF6Ax
	AfhyUEoQMljwoDUWY/ytexfm8RI66+xl6YCRYMg1I55I6vGUPrCV2cSMt+D/4hz06AoMwEXf3Su
	idvfBeKSZpVJFs2Sr+M2hatETe2Bx+5lc5zVAzO5NmtHneEsaratz+YZJWPZzh49mQUq9M0yaU+
	dtKjaeYqndBgtJVYyRWrrNjoWpHf1x5VbzhNNR4WHpjyqqIXBz/9esF5w7KA2d6xMmSOOBZ3RHQ
	gJfpyPu39dA74dHXIChJd//wvxdxP/aCMl77c/bibPg=
X-Received: by 2002:a05:701b:4213:10b0:185:6c8c:d860 with SMTP id a92af1059eb24-1b5568aac8emr34877200c88.5.1796116001570;
        Tue, 01 Dec 2026 01:06:41 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm81253704c88.15.2026.12.01.01.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:06:41 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] KVM: selftests: Fix three leaked resources
Date: Tue,  1 Dec 2026 14:36:29 +0530
Message-ID: <20261201090632.2482795-1-gokul02k@gmail.com>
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

Three resource leaks found while auditing the selftests, all on paths
that run normally rather than on error paths.

Patches 1 and 2 are both /dev/sev descriptors. The first is the one that
matters: every SEV VM opens /dev/sev into vm->arch.sev_fd and nothing
ever closes it, because x86 never provided a kvm_arch_vm_release(). arm64 is the only architecture
that overrides that hook today. The second is sev_init2_tests.c opening
the device once per KVM_SEV_INIT2 ioctl and keeping none of them.

Patch 3 is unrelated to SEV: kvm_binary_stats_test.c loses the id string
when the kernel reports no stats descriptors.

Compile-tested and run on an AMD host without SEV, so patches 1 and 2
are compile-tested only - the paths they touch need an SEV-capable
machine. kvm_binary_stats_test passes 4/4 before and after patch 3. Nine
x86 selftests were run with and without patch 1, which touches the
library every x86 test links, and gave identical results:
set_memory_region_test and x86/state_test fail both ways, as this host's
kernel is older than the tree, and x86/kvm_clock_test skips.

Gokul K (3):
  KVM: selftests: Close /dev/sev when an SEV VM is released
  KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
  KVM: selftests: Free the stats id string when no stats are defined

 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 1 +
 tools/testing/selftests/kvm/lib/x86/processor.c     | 6 ++++++
 tools/testing/selftests/kvm/x86/sev_init2_tests.c   | 5 ++++-
 3 files changed, 11 insertions(+), 1 deletion(-)

-- 
2.51.0


