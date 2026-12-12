Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118715;
	b=BA9xJmcIrdCwhOZhMjMmrX8PdEcNVNBFSN0j9dROJXI1ff4OHxbBLyb/4jnpgmgPMnkx
	 XQ1S2c57Q/ZFERA9n0n1Uk0N9JNgijzbPeGNEDmztsVnFJJMnNZKsg3Pe22Gx/Dh5tYvO
	 DbcKOoIg6GrlxaKZxvmIoAd1seTbj9H7xfrzKrHMIsj0mxBA64whPgroSxWhQqkFUiIKW
	 W46+F7pYV7aXSxdfF8J6GhGooC00XmZynUUb74f5WHq4G0MZb/KDP7Me4nR8QjoWMsq0g
	 P9bKTlAaL6mKi0facZN5Sm72j43G1cHyC5sMlr9eH/M8wdYIaUcocxNy2DgaNHJ25vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/TSiU9J44Q/UG8Uiv8s2La1Up0HRfZnS1xRJfCGkeY=;
	b=3JhXxqKGQH8Q69Dy40sEFJhh1/mKfGddYV3CNiTSNt9p2q6iaBA/6Im8ffrfOkeHx1LP
	 48orM0Kalsy9qad7mh4YXPu8Eeee4PiJ6N9rJcJmetg4524f+IXIk3Wy7z0Q4y3YFYzIp
	 yCmYvpc0FeGA1ZfK6L3NOI3Xa6Kh35Y9dIBnQ0ifhUK2hyq3kFdUJKFh2CZt1VAChA+ci
	 CTNR7raqBN/oOu7yFsLXHa7I95LTKSsssOx6E6cqL+pHZSot8UJyp3JxL7Rnh/ss9fN9M
	 dK7bv5hYoOEE16k4DgbpWnFJMKwsDQ3M1F3KJwBi5LjJle8wNpcrWUs4wDa0H5z7xoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J43Uz0mM;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A03B606A31A
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 23:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A03B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J43Uz0mM
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2338724a91.1
        for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 15:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118714; x=1797723514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/TSiU9J44Q/UG8Uiv8s2La1Up0HRfZnS1xRJfCGkeY=;
        b=J43Uz0mMjFWaHv+fCwsR4g9BMmGBjAombaph0JNvtGibVcYmE6SkC0YQIWbOROnwu5
         ffRLDvIP4wLUXlZTAc3VscXDunjoO2BAUlowK25RgCllNzKTaUPAFgC3gD5hszWXZAh7
         JGoPG32j0guWp/S1N1jBQrCsQkPVmxNdwCU0xnl0PSeFVngwEQgClPDcBzDHofSIkWW6
         DqPAt0zCMu0Y+OpizN34TcrW8I3yuHWKXJoSMXkuYcSwutdy0Zdm9WZFkAKp5/xiuOVm
         QyJ/+aWcqgJkPZKxjDJiYYTKWS15MjJru49f4yeEyO0mjpoH1vLHK0f9d/+CwWW0kbUn
         /s8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118714; x=1797723514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/TSiU9J44Q/UG8Uiv8s2La1Up0HRfZnS1xRJfCGkeY=;
        b=INefPeTNUY7iHRnjUHDRnSPxrKvIjcT7Pj98aUqxBmueAzVol2IO7/N7STdLaEuc4P
         MYnKzqt3z0zkROdLrVJ1kZeVER7sTSaSOFqFs5hiX93YhkwzaOrBFSFvXQG2uQjFFm+v
         QhgoS4aJM0Lh7JvBhR7pcKme8l3dFRP68XPngonkgYn8jS4BADrrFfb4ClNm7Q6yhoTG
         RlWl3NEDBcO9GsS6scN4fl2KYQnll/q/YUKGsVSmIPlgjs8ObbjoS2fFZGNxHh0UURKq
         aSL0L55KdToXNjE1YHBWcI7Ud1aMvFIi7qM7u7VZOPO0OUGA6Vgn3cZgQDms2825i8ys
         oKbQ==
X-Forwarded-Encrypted: i=1; AL+hErGjeV/m82Bv1A2Q4TW7+ma9Z270IWlnXbPnpMiETUqrS1SHQs9+KEp62Ry5/Q0bfSNxMeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7luzKZS5kv8g9QQTHILnYJvDcVpHdhX4TQwmih5AfW+G3BaJW
	UCTyv3zrTGz7PfLZ/XMIfFzNVcLsoUOanyR5/I7IjDsi6tHwgkwN46nw
X-Gm-Gg: AZFdTZfxECF9Nrk5M+QzKrntrTa1BX7SvfS7wh3wMFgczvXmZxwaROUHhXLnhdkSHh5
	/RBSev7woNXMdUpCsxV3lhIFzTlDN08j9P45WSJZPesH3OAemr6/6jf+rH3OSi/ghNlUxmyjD56
	PUDP3iAW2T25L0Vt+ki7fgyD2ZK55uF0eSFt1EiCrHwJLmciwn9l0UT5qMi21Cf8QnZALDMewXj
	3E4b5Rykz6maHmjJoA2QHJIkiJDLjuw6tpyqIJzXKA279IMyCGEB2P3qK8OAn9Cr3oe/2yNs17w
	ugEfkclAfJ+lV0z5gtJ0Ma0mv90lR/1fR1NZeAPuEbw3l3RGUhRBIE6mX5nQ/bKvwo4SoYXluoH
	RUwp34Kqmf/rFwIXQQjyL83TmLjYJh5XAsyyldVOnjzygsZyJzVKG9VzvQoR0Y9HCNSzfViWglf
	ci4C3+5E2MyzWgRUAQL+uwNMuLCFGk5C0d0IUsHw0HQIgKDyufL3MoRDPdOBibtn1EzUVHgCQgF
	iJPOUwR3uJ/Ke6UfoUYPsTIDVK4XTshnqM2Qw7z+BXvZ5qtVJi9f9t6XvSFBope98iaAjHeC5yZ
	7cHZkO7n7PEmtklWbW5zFh1IJkrupUlzactaxsm1SHpCOmoZMfkvqnDSDEt7yYAP7JHa9vYEqqI
	qpSdV12sxZutOwOqQx5k12p/6xox92EN/F/8TXdFHN42+8M2/a2mLH6M5Gny6I3AJqWIDxldF4h
	+X7O2Ydrj1Xo3wIX3zf/o6GiiMfFujM5A=
X-Received: by 2002:a17:90b:1e41:b0:3b3:b8dc:5e0b with SMTP id 98e67ed59e1d1-3b8dce876a7mr1835576a91.14.1797118713784;
        Sat, 12 Dec 2026 15:38:33 -0800 (PST)
Received: from cs-arch-srv04.cmpt.sfu.ca (cs-arch-srv04.cmpt.sfu.ca. [142.58.10.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm759420b3a.6.2026.12.12.15.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:38:33 -0800 (PST)
From: Mahmoud Abumandour <ma.mandourr@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Jim Mattson <jmattson@google.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mahmoud Abumandour <ma.mandourr@gmail.com>
Subject: [PATCH v4 0/2] KVM: nVMX: Don't clobber VM-Entry instruction length on soft INTn exits
Date: Sat, 12 Dec 2026 15:38:04 -0800
Message-ID: <20261212233806.1736469-1-ma.mandourr@gmail.com>
X-Mailer: git-send-email 2.50.1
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

KVM writes the length of a soft INTn that L2 was vectoring at the time of a
nested VM-Exit into vmcs12's VM-Entry instruction length instead of the VM-Exit
instruction length.

v4:
 - Drop patch 1 and delete both instruction length stores in
   vmcs12_save_pending_event() instead (Jim).
 - Also test VM-Exits that KVM synthesizes, including Sashiko's v1
   scenario (Jim).

v3:
 - Rebased onto kvm-x86/next.

v2:
 - New Patch 1
 - Same Patch 2 from v1 (with commit message changes)
 - Patch 3 now extends nested_exceptions_test instead of adding a new test
   (suggested by Sashiko).

Mahmoud Abumandour (2):
  KVM: nVMX: Don't clobber VM-Entry instruction length when saving soft
    INTn
  KVM: selftests: Verify nested VM-Exits while vectoring INT3 and INTn

 arch/x86/kvm/vmx/nested.c                     | 12 +--
 .../kvm/x86/nested_exceptions_test.c          | 81 ++++++++++++++++++-
 2 files changed, 84 insertions(+), 9 deletions(-)


base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.50.1

